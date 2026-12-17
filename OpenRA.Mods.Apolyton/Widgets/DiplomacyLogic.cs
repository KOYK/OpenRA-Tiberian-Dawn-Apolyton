using System.Linq;
using OpenRA.Mods.Apolyton.Traits;
using OpenRA.Mods.Common.Widgets;
using OpenRA.Traits;
using OpenRA.Widgets;

namespace OpenRA.Mods.Apolyton.Widgets
{
	[Desc("Toggles the diplomacy panel and lists every other player with a button to ally, accept, decline or break.")]
	public class DiplomacyLogic : ChromeLogic
	{
		// How long the alliance button stays on one picture while an alliance request is waiting.
		const int FlashMilliseconds = 1000;

		readonly System.Action flash;

		[ObjectCreator.UseCtor]
		public DiplomacyLogic(Widget widget, World world)
		{
			var panel = widget.Get<ContainerWidget>("DIPLOMACY_PANEL");
			var list = panel.Get<ScrollPanelWidget>("PLAYER_LIST");
			var template = list.Get<ContainerWidget>("ROW_TEMPLATE");
			list.RemoveChildren();

			var toggle = widget.Get<ButtonWidget>("DIPLOMACY_BUTTON");
			toggle.OnClick = () => panel.Visible ^= true;
			panel.Get<ButtonWidget>("CLOSE").OnClick = () => panel.Visible = false;
			panel.Visible = false;

			var me = world.LocalPlayer;
			if (me == null || !Diplomacy.CanTakePart(me))
			{
				widget.Visible = false;
				return;
			}

			var mine = me.PlayerActor.Trait<Diplomacy>();
			if (!mine.Enabled)
			{
				widget.Visible = false;
				return;
			}

			// While a request is waiting the button swaps between the normal and the red picture.
			long alertSince = -1;
			flash = () =>
			{
				if (!mine.Incoming.Keys.Any(Diplomacy.CanTakePart))
				{
					alertSince = -1;
					toggle.Background = "alliance-button";
					return;
				}

				if (alertSince < 0)
					alertSince = Game.RunTime;

				var red = (Game.RunTime - alertSince) / FlashMilliseconds % 2 == 0;
				toggle.Background = red ? "alliance-button-alert" : "alliance-button";
			};

			var alliedVictory = panel.Get<CheckboxWidget>("ALLIED_VICTORY");
			alliedVictory.IsChecked = () => mine.AlliedVictory;
			alliedVictory.OnClick = () =>
			{
				var order = new Order(Diplomacy.AlliedVictoryOrder, me.PlayerActor, Target.FromActor(me.PlayerActor), false)
				{
					TargetString = mine.AlliedVictory ? "false" : "true"
				};

				world.IssueOrder(order);
			};

			foreach (var other in world.Players.Where(p => p != me && Diplomacy.CanTakePart(p)))
			{
				var theirs = other.PlayerActor.Trait<Diplomacy>();
				var p = other;
				var row = (ContainerWidget)template.Clone();
				row.IsVisible = () => Diplomacy.CanTakePart(p);

				var name = row.Get<LabelWidget>("NAME");
				name.GetText = () => p.ResolvedPlayerName;
				name.GetColor = () => p.Color;

				var status = row.Get<LabelWidget>("STATUS");
				status.GetText = () =>
				{
					if (mine.IsPermanent(p))
						return FluentProvider.GetMessage("label-diplomacy-permanent");
					if (me.IsAlliedWith(p) && mine.AskedPermanent(p))
						return FluentProvider.GetMessage("label-diplomacy-permanent-sent");
					if (me.IsAlliedWith(p) && theirs.AskedPermanent(me))
						return FluentProvider.GetMessage("label-diplomacy-permanent-asked");
					if (me.IsAlliedWith(p))
						return FluentProvider.GetMessage("label-diplomacy-allied");
					if (mine.HasIncoming(p))
						return FluentProvider.GetMessage("label-diplomacy-incoming");
					if (mine.HasOutgoing(p) || theirs.HasIncoming(me))
						return FluentProvider.GetMessage("label-diplomacy-pending");
					return FluentProvider.GetMessage("label-diplomacy-enemy");
				};

				var main = row.Get<ButtonWidget>("MAIN");
				main.IsDisabled = () => mine.IsPermanent(p) || (!me.IsAlliedWith(p) && !mine.HasOutgoing(p) && Diplomacy.WouldAllyEveryone(world, me, p));
				main.GetText = () =>
				{
					if (me.IsAlliedWith(p))
						return FluentProvider.GetMessage("button-diplomacy-break");
					if (mine.HasIncoming(p))
						return FluentProvider.GetMessage("button-diplomacy-accept");
					if (mine.HasOutgoing(p))
						return FluentProvider.GetMessage("button-diplomacy-cancel");
					return FluentProvider.GetMessage("button-diplomacy-propose");
				};

				main.OnClick = () =>
				{
					string order;
					if (me.IsAlliedWith(p))
						order = Diplomacy.Break;
					else if (mine.HasIncoming(p))
						order = Diplomacy.Accept;
					else if (mine.HasOutgoing(p))
						order = Diplomacy.Cancel;
					else
						order = Diplomacy.Request;

					world.IssueOrder(Diplomacy.MakeOrder(order, me, p));
				};

				var give = row.Get<ButtonWidget>("GIVE");
				give.IsDisabled = () => !me.IsAlliedWith(p);
				give.OnClick = () =>
				{
					var selected = world.Selection.Actors.Where(a => a.Owner == me && a.IsInWorld && !a.IsDead && Diplomacy.CanGive(a)).ToArray();
					if (selected.Length > 0)
						world.IssueOrder(new Order(Diplomacy.Give, me.PlayerActor, Target.FromActor(p.PlayerActor), false, selected));
				};

				var permanent = row.Get<ButtonWidget>("PERMANENT");
				permanent.IsDisabled = () => !me.IsAlliedWith(p) || mine.IsPermanent(p) || mine.AskedPermanent(p);
				permanent.OnClick = () => world.IssueOrder(Diplomacy.MakeOrder(Diplomacy.Permanent, me, p));

				var decline = row.Get<ButtonWidget>("DECLINE");
				decline.IsVisible = () => mine.HasIncoming(p);
				decline.OnClick = () => world.IssueOrder(Diplomacy.MakeOrder(Diplomacy.Decline, me, p));

				list.AddChild(row);
			}
		}

		public override void Tick()
		{
			flash?.Invoke();
		}
	}
}
