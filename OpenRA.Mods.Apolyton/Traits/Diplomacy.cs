using System.Collections.Generic;
using System.Linq;
using OpenRA.Graphics;
using OpenRA.Mods.Common.Traits;
using OpenRA.Traits;

namespace OpenRA.Mods.Apolyton.Traits
{
	[TraitLocation(SystemActors.Player)]
	[Desc("Lets a player propose, accept, decline and break simple one to one alliances during the game.",
		"Attach to the Player actor. Changes the engine relationship masks, so allies stop attacking each other.")]
	public class DiplomacyInfo : TraitInfo, ILobbyOptions
	{
		[Desc("Seconds of game time before an unanswered request expires.")]
		public readonly int RequestTimeoutSeconds = 120;

		[FluentReference]
		[Desc("Label of the lobby checkbox that turns in-game alliances on.")]
		public readonly string CheckboxLabel = "checkbox-alliances.label";

		[FluentReference]
		[Desc("Description of the lobby checkbox that turns in-game alliances on.")]
		public readonly string CheckboxDescription = "checkbox-alliances.description";

		[Desc("Default value of the lobby checkbox.")]
		public readonly bool CheckboxEnabled = false;

		[Desc("Prevent the lobby checkbox from being changed.")]
		public readonly bool CheckboxLocked = false;

		[Desc("Whether to show the lobby checkbox.")]
		public readonly bool CheckboxVisible = true;

		[Desc("Display order of the lobby checkbox.")]
		public readonly int CheckboxDisplayOrder = 9;

		IEnumerable<LobbyOption> ILobbyOptions.LobbyOptions(MapPreview map)
		{
			yield return new LobbyBooleanOption(map, "alliances",
				CheckboxLabel, CheckboxDescription, CheckboxVisible, CheckboxDisplayOrder, CheckboxEnabled, CheckboxLocked);
		}

		public override object Create(ActorInitializer init) { return new Diplomacy(init.Self, this); }
	}

	public class Diplomacy : IResolveOrder, ITick, IWorldLoaded, INotifyCreated, ISync
	{
		public const string Request = "DiplomacyRequest";
		public const string Cancel = "DiplomacyCancel";
		public const string Accept = "DiplomacyAccept";
		public const string Decline = "DiplomacyDecline";
		public const string Break = "DiplomacyBreak";
		public const string Give = "DiplomacyGive";
		public const string Permanent = "DiplomacyPermanent";
		public const string AlliedVictoryOrder = "DiplomacyAlliedVictory";

		readonly DiplomacyInfo info;
		readonly Actor self;
		readonly Dictionary<Player, int> incoming = new();
		readonly Dictionary<Player, int> outgoing = new();
		readonly List<Player> expired = new();
		readonly HashSet<Player> permanentAsked = new();
		readonly HashSet<Player> permanent = new();
		readonly HashSet<Player> declinedBy = new();
		WorldRenderer worldRenderer;

		[Sync]
		bool alliedVictory = true;

		[Sync]
		bool humanAllianceSeen;

		public Diplomacy(Actor self, DiplomacyInfo info)
		{
			this.self = self;
			this.info = info;
		}

		/// <summary>Requests sent to this player, with the world tick they were sent on.</summary>
		public IReadOnlyDictionary<Player, int> Incoming => incoming;

		/// <summary>False when the lobby option Alliances is off.</summary>
		public bool Enabled { get; private set; }

		/// <summary>The player's own Allied victory box. The player can toggle it at any time.</summary>
		public bool AlliedVictory => alliedVictory;

		/// <summary>True once any human player has formed an alliance during this game. It stays true afterwards.</summary>
		public bool HumanAllianceSeen => humanAllianceSeen;

		/// <summary>True when this player declined an alliance request of <paramref name="by"/>. Bots do not ask again.</summary>
		public bool HasDeclined(Player by) => declinedBy.Contains(by);

		public bool IsPermanent(Player with) => permanent.Contains(with);
		public bool AskedPermanent(Player with) => permanentAsked.Contains(with);

		void INotifyCreated.Created(Actor self)
		{
			Enabled = self.World.LobbyInfo.GlobalSettings.OptionOrDefault("alliances", info.CheckboxEnabled);
		}

		public bool HasOutgoing(Player to) => outgoing.ContainsKey(to);
		public bool HasIncoming(Player from) => incoming.ContainsKey(from);

		public static bool CanTakePart(Player p)
		{
			return p != null && p.Playable && !p.NonCombatant && !p.Spectating;
		}

		/// <summary>Actors with a build limit (Temple of Nod, Advanced Communications Center and so on) cannot be given away.</summary>
		public static bool CanGive(Actor actor) => actor.Info.TraitInfoOrDefault<BuildableInfo>() is not { BuildLimit: > 0 };

		/// <summary>A player who takes part and has not lost yet.</summary>
		public static bool IsAlive(Player p)
		{
			return CanTakePart(p) && p.WinState != WinState.Lost;
		}

		/// <summary>Only living allies count. Once an ally is defeated the player is free to make a new alliance.</summary>
		public static bool HasAnyAlly(World world, Player p)
		{
			return world.Players.Any(q => q != p && IsAlive(q) && p.IsAlliedWith(q));
		}

		/// <summary>A player may never be allied with every other living player. The last one has to stay out.</summary>
		public static bool WouldAllyEveryone(World world, Player a, Player b)
		{
			return Completes(world, a, b) || Completes(world, b, a);
		}

		static bool Completes(World world, Player p, Player with)
		{
			return world.Players.All(q => q == p || q == with || !IsAlive(q) || p.IsAlliedWith(q));
		}

		public static Order MakeOrder(string name, Player from, Player to)
		{
			return new Order(name, from.PlayerActor, Target.FromActor(to.PlayerActor), false);
		}

		void IWorldLoaded.WorldLoaded(World w, WorldRenderer wr) { worldRenderer = wr; }

		void ITick.Tick(Actor self)
		{
			expired.Clear();
			foreach (var kv in outgoing)
				if ((long)(self.World.WorldTick - kv.Value) * self.World.Timestep > info.RequestTimeoutSeconds * 1000L)
					expired.Add(kv.Key);

			foreach (var other in expired)
			{
				outgoing.Remove(other);
				var otherDiplomacy = other.PlayerActor.TraitOrDefault<Diplomacy>();
				otherDiplomacy?.incoming.Remove(self.Owner);
			}
		}

		void IResolveOrder.ResolveOrder(Actor self, Order order)
		{
			if (!Enabled || !order.OrderString.StartsWith("Diplomacy", System.StringComparison.Ordinal) || order.Target.Type != TargetType.Actor)
				return;

			var other = order.Target.Actor.Owner;
			var me = self.Owner;
			if (order.OrderString == AlliedVictoryOrder)
			{
				if (other == me && CanTakePart(me))
					alliedVictory = order.TargetString == "true";

				return;
			}

			if (other == me || !CanTakePart(me) || !CanTakePart(other))
				return;

			var otherDiplomacy = other.PlayerActor.TraitOrDefault<Diplomacy>();
			if (otherDiplomacy == null)
				return;

			switch (order.OrderString)
			{
				case Request:
					if (me.IsAlliedWith(other) || outgoing.ContainsKey(other))
						return;

					if (WouldAllyEveryone(self.World, me, other))
					{
						Notify(me, other, "notification-diplomacy-last-player", "notification-diplomacy-last-player");
						return;
					}

					// Both sides asked each other, so treat it as accepted.
					if (incoming.ContainsKey(other))
					{
						FormAlliance(me, other);
						return;
					}

					outgoing[other] = self.World.WorldTick;
					otherDiplomacy.incoming[me] = self.World.WorldTick;
					Notify(me, other, "notification-diplomacy-request-sent", "notification-diplomacy-request-received");
					break;

				case Cancel:
					if (outgoing.Remove(other))
						otherDiplomacy.incoming.Remove(me);
					break;

				case Accept:
					if (incoming.ContainsKey(other) && !WouldAllyEveryone(self.World, me, other))
						FormAlliance(me, other);
					break;

				case Decline:
					if (incoming.Remove(other))
					{
						otherDiplomacy.outgoing.Remove(me);
						declinedBy.Add(other);
						Notify(me, other, "notification-diplomacy-declined-by-you", "notification-diplomacy-declined");
					}

					break;

				case Break:
					if (me.IsAlliedWith(other) && !permanent.Contains(other))
						BreakAlliance(me, other);
					break;

				case Permanent:
					if (!me.IsAlliedWith(other) || permanent.Contains(other) || !permanentAsked.Add(other))
						return;

					if (otherDiplomacy.permanentAsked.Contains(me))
						LockAlliance(me, other);
					else
						Notify(me, other, "notification-diplomacy-permanent-sent", "notification-diplomacy-permanent-asked");
					break;

				case Give:
					if (!me.IsAlliedWith(other) || order.ExtraActors == null)
						return;

					foreach (var actor in order.ExtraActors)
						if (actor.Owner == me && actor.IsInWorld && !actor.IsDead && CanGive(actor))
							actor.ChangeOwner(other);

					break;
			}
		}

		void FormAlliance(Player a, Player b)
		{
			Clear(a, b);
			RemoveShroudSources(a, b);
			SetRelationship(a, b, true);
			SetRelationship(b, a, true);
			AddShroudSources(a, b);

			// The first alliance of a human player lets the bots start allying with each other.
			if (!a.IsBot || !b.IsBot)
				foreach (var p in self.World.Players)
					if (p.PlayerActor.TraitOrDefault<Diplomacy>() is { } d)
						d.humanAllianceSeen = true;

			// Once a bot is allied, the requests of the other bots to either side are void.
			if (a.IsBot || b.IsBot)
				DropBotRequests(a, b);

			Notify(a, b, "notification-diplomacy-allied", "notification-diplomacy-allied");
			RefreshCells(a, b);
			RefreshColors();
		}

		static void DropBotRequests(Player a, Player b)
		{
			foreach (var (target, partner) in new[] { (a, b), (b, a) })
			{
				var d = target.PlayerActor.Trait<Diplomacy>();
				foreach (var from in d.incoming.Keys.Where(p => p.IsBot && p != partner).ToList())
				{
					d.incoming.Remove(from);
					from.PlayerActor.Trait<Diplomacy>().outgoing.Remove(target);
				}
			}
		}

		void LockAlliance(Player a, Player b)
		{
			var da = a.PlayerActor.Trait<Diplomacy>();
			var db = b.PlayerActor.Trait<Diplomacy>();
			da.permanentAsked.Remove(b);
			db.permanentAsked.Remove(a);
			da.permanent.Add(b);
			db.permanent.Add(a);
			Notify(a, b, "notification-diplomacy-permanent", "notification-diplomacy-permanent");
		}

		void BreakAlliance(Player a, Player b)
		{
			Clear(a, b);
			RemoveForeignPassengers(a, b);
			RemoveShroudSources(a, b);
			SetRelationship(a, b, false);
			SetRelationship(b, a, false);
			AddShroudSources(a, b);
			Notify(a, b, "notification-diplomacy-broken-by-you", "notification-diplomacy-broken");
			RefreshCells(a, b);
			RefreshColors();
		}

		static void Clear(Player a, Player b)
		{
			var da = a.PlayerActor.Trait<Diplomacy>();
			var db = b.PlayerActor.Trait<Diplomacy>();
			da.incoming.Remove(b);
			da.outgoing.Remove(b);
			db.incoming.Remove(a);
			db.outgoing.Remove(a);
			da.permanentAsked.Remove(b);
			db.permanentAsked.Remove(a);
		}

		static void SetRelationship(Player p, Player q, bool ally)
		{
			if (ally)
			{
				p.AlliedPlayersMask = p.AlliedPlayersMask.Union(q.PlayerMask);
				p.EnemyPlayersMask = p.EnemyPlayersMask.Except(q.PlayerMask);
			}
			else
			{
				p.EnemyPlayersMask = p.EnemyPlayersMask.Union(q.PlayerMask);
				p.AlliedPlayersMask = p.AlliedPlayersMask.Except(q.PlayerMask);
			}
		}

		// Only the local player sees the messages. First key is for the player who acted, second for the other one.
		void Notify(Player actor, Player other, string actorKey, string otherKey)
		{
			var local = self.World.LocalPlayer;
			if (local == actor)
				TextNotificationsManager.AddSystemLine(FluentProvider.GetMessage(actorKey, "player", other.ResolvedPlayerName));
			else if (local == other)
				TextNotificationsManager.AddSystemLine(FluentProvider.GetMessage(otherKey, "player", actor.ResolvedPlayerName));
		}

		// The pathfinder caches per cell who may crush or pass through the units in it.
		// That cache only updates when a cell changes, so mark every cell of both players as changed.
		void RefreshCells(Player a, Player b)
		{
			var world = self.World;
			foreach (var actor in world.Actors)
			{
				if (actor.IsDead || !actor.IsInWorld || (actor.Owner != a && actor.Owner != b))
					continue;

				var space = actor.OccupiesSpace;
				if (space != null)
					world.ActorMap.UpdateOccupiedCells(space);
			}
		}

		// Units of one player that ride in a transport of the other player are removed from the game when the alliance ends.
		void RemoveForeignPassengers(Player a, Player b)
		{
			var removed = new List<Actor>();
			foreach (var transport in self.World.Actors.Where(x => !x.IsDead && (x.Owner == a || x.Owner == b)).ToList())
			{
				var cargo = transport.TraitOrDefault<Cargo>();
				if (cargo == null)
					continue;

				var other = transport.Owner == a ? b : a;
				foreach (var passenger in cargo.Passengers.Where(p => p.Owner == other).ToList())
				{
					cargo.Unload(transport, passenger);
					removed.Add(passenger);
				}
			}

			foreach (var passenger in removed)
				passenger.Dispose();
		}

		// Vision sources are registered per player when an actor enters the world and only recalculated when it moves.
		// Remove them before the relationship changes (removal checks the old relationship) and add them after.
		void RemoveShroudSources(Player a, Player b)
		{
			foreach (var actor in self.World.Actors)
			{
				if (actor.IsDead || !actor.IsInWorld || (actor.Owner != a && actor.Owner != b))
					continue;

				foreach (var source in actor.TraitsImplementing<AffectsShroud>())
					((INotifyRemovedFromWorld)source).RemovedFromWorld(actor);
			}
		}

		void AddShroudSources(Player a, Player b)
		{
			foreach (var actor in self.World.Actors)
			{
				if (actor.IsDead || !actor.IsInWorld || (actor.Owner != a && actor.Owner != b))
					continue;

				foreach (var source in actor.TraitsImplementing<AffectsShroud>())
					((INotifyAddedToWorld)source).AddedToWorld(actor);
			}
		}

		// Reapplies the "stance colors" setting, so allies change color at once.
		void RefreshColors()
		{
			if (worldRenderer != null)
				Player.SetupRelationshipColors(self.World.Players, self.World.RenderPlayer ?? self.World.LocalPlayer, worldRenderer, false);
		}
	}
}
