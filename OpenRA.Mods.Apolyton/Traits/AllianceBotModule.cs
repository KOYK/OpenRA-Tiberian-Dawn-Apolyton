using System.Collections.Generic;
using System.Linq;
using OpenRA.Mods.Common.Traits;
using OpenRA.Traits;

namespace OpenRA.Mods.Apolyton.Traits
{
	[TraitLocation(SystemActors.Player)]
	[Desc("Lets a bot send and answer alliance requests.",
		"It sends requests to the closest living player that is not its ally: to human players after FirstRequestSeconds",
		"of game time, to other bots only after a human player has formed an alliance (that stays true even if the human is no longer allied).",
		"It accepts only when neither side has a living ally, the requester's score is equal or higher than the bot's score",
		"and the requester is closer to the bot than every other living enemy. Everything else is declined.",
		"The answer is worked out again for every request.",
		"Once allied, the bot always has Permanent clicked towards a human ally, and its Allied victory box stays ticked.")]
	public class AllianceBotModuleInfo : ConditionalTraitInfo, Requires<DiplomacyInfo>
	{
		[Desc("Ticks the bot waits before answering a request.")]
		public readonly int ReactionDelay = 100;

		[Desc("Actor types used to measure the distance between two players (short names).",
			"The distance is the shortest one between any actor of these types of the one player and any of the other.")]
		public readonly HashSet<string> DistanceActors = new() { "fact" };

		[Desc("Seconds of game time after the start before the bot sends its first request.")]
		public readonly int FirstRequestSeconds = 30;

		[Desc("Seconds before the bot asks the same player again.")]
		public readonly int RetrySeconds = 120;

		public override object Create(ActorInitializer init) { return new AllianceBotModule(init.Self, this); }
	}

	public class AllianceBotModule : ConditionalTrait<AllianceBotModuleInfo>, IBotTick
	{
		readonly World world;
		readonly Player player;
		readonly Diplomacy diplomacy;
		readonly HashSet<Player> answered = new();
		readonly List<Player> gone = new();
		readonly Dictionary<Player, int> nextAsk = new();

		public AllianceBotModule(Actor self, AllianceBotModuleInfo info)
			: base(info)
		{
			world = self.World;
			player = self.Owner;
			diplomacy = self.Trait<Diplomacy>();
		}

		void IBotTick.BotTick(IBot bot)
		{
			gone.Clear();
			foreach (var p in answered)
				if (!diplomacy.HasIncoming(p))
					gone.Add(p);

			foreach (var p in gone)
				answered.Remove(p);

			// The bot always has Permanent clicked towards every human ally, so the alliance becomes
			// permanent at once when the human clicks it. Its own Allied victory box is never unticked.
			if (diplomacy.Enabled)
			{
				foreach (var ally in world.Players)
				{
					if (!ally.IsBot && Diplomacy.CanTakePart(ally) && player.IsAlliedWith(ally) && !diplomacy.IsPermanent(ally) && !diplomacy.AskedPermanent(ally))
						bot.QueueOrder(Diplomacy.MakeOrder(Diplomacy.Permanent, player, ally));
				}
			}

			foreach (var kv in diplomacy.Incoming)
			{
				if (answered.Contains(kv.Key) || world.WorldTick - kv.Value < Info.ReactionDelay)
					continue;

				answered.Add(kv.Key);
				bot.QueueOrder(Diplomacy.MakeOrder(Wants(kv.Key) ? Diplomacy.Accept : Diplomacy.Decline, player, kv.Key));
			}

			if (world.WorldTick % 25 == 0)
				AskSomebody(bot);
		}

		void AskSomebody(IBot bot)
		{
			if (!diplomacy.Enabled || !Diplomacy.IsAlive(player) || Diplomacy.HasAnyAlly(world, player))
				return;

			if ((long)world.WorldTick * world.Timestep < Info.FirstRequestSeconds * 1000L)
				return;

			var mine = Positions(player);
			Player best = null;
			var bestDistance = int.MaxValue;
			foreach (var other in world.Players)
			{
				if (other == player || !Diplomacy.IsAlive(other) || player.IsAlliedWith(other))
					continue;

				// Bots only ally with each other after a human player has made an alliance.
				// A bot waits for the answer of a bot before it asks the next one. Open requests to humans do not block it.
				if (other.IsBot && (!diplomacy.HumanAllianceSeen || Diplomacy.HasAnyAlly(world, other)))
					continue;

				if (other.IsBot && world.Players.Any(q => q.IsBot && diplomacy.HasOutgoing(q)))
					continue;

				if (Diplomacy.WouldAllyEveryone(world, player, other))
					continue;

				// A player who declined this bot is never asked again.
				if (other.PlayerActor.Trait<Diplomacy>().HasDeclined(player))
					continue;

				if (diplomacy.HasIncoming(other) || (nextAsk.TryGetValue(other, out var until) && world.WorldTick < until))
					continue;

				var distance = Distance(mine, Positions(other));
				if (best == null || distance < bestDistance)
				{
					best = other;
					bestDistance = distance;
				}
			}

			if (best == null)
				return;

			nextAsk[best] = world.WorldTick + (int)(Info.RetrySeconds * 1000L / world.Timestep);
			bot.QueueOrder(Diplomacy.MakeOrder(Diplomacy.Request, player, best));
		}

		bool Wants(Player requester)
		{
			// One alliance each: neither side may have an ally of any kind, human or bot.
			if (Diplomacy.HasAnyAlly(world, requester) || Diplomacy.HasAnyAlly(world, player))
				return false;

			// Nobody may end up allied with every living player.
			if (Diplomacy.WouldAllyEveryone(world, player, requester))
				return false;

			// The requester has to be at least as strong as the bot.
			if (Score(requester) < Score(player))
				return false;

			// The requester has to be closer than every other living enemy. Dead players do not count.
			var mine = Positions(player);
			var distance = Distance(mine, Positions(requester));
			if (distance == int.MaxValue)
				return false;

			foreach (var other in world.Players)
			{
				if (other == player || other == requester || !Diplomacy.CanTakePart(other) || other.WinState == WinState.Lost)
					continue;

				if (Distance(mine, Positions(other)) <= distance)
					return false;
			}

			return true;
		}

		List<CPos> Positions(Player p)
		{
			return world.Actors
				.Where(a => a.Owner == p && a.IsInWorld && !a.IsDead && Info.DistanceActors.Contains(a.Info.Name))
				.Select(a => a.Location)
				.ToList();
		}

		static int Distance(List<CPos> from, List<CPos> to)
		{
			var best = int.MaxValue;
			foreach (var f in from)
				foreach (var t in to)
					best = System.Math.Min(best, (f - t).Length);

			return best;
		}

		static int Score(Player p)
		{
			return p.PlayerActor.TraitOrDefault<PlayerExperience>()?.Experience ?? 0;
		}
	}
}
