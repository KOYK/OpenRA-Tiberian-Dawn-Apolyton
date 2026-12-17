using System.Collections.Generic;
using System.Linq;
using OpenRA.Mods.Common.Traits;
using OpenRA.Mods.Common.Widgets;
using OpenRA.Widgets;

namespace OpenRA.Mods.Apolyton.Widgets
{
	[Desc("Picks the picture of the production tab buttons: green, red when nothing can be built, yellow for the selected tab,",
		"and a grey blink when something was finished in a tab that is not selected. Goes after ProductionTabsLogic on ProductionTabs.")]
	public class ProductionTabsBlinkLogic : ChromeLogic
	{
		// One pulse is grey for this long, then green for the same time. A finished building pulses until its tab is selected.
		const int PulseMilliseconds = 400;

		class GroupState
		{
			public ProductionTypeButtonWidget Button;
			public long BlinkStart = -1;
			public int DoneCount;
			public bool Armed;
			public Dictionary<ProductionItem, bool> NearlyDone = new();
		}

		readonly ProductionTabsWidget tabs;
		readonly List<GroupState> states = new();

		[ObjectCreator.UseCtor]
		public ProductionTabsBlinkLogic(Widget widget, World world)
		{
			tabs = widget.Get<ProductionTabsWidget>("PRODUCTION_TABS");

			foreach (var child in Ui.Root.Get(tabs.TypesContainer).Children.OfType<ProductionTypeButtonWidget>())
			{
				var state = new GroupState { Button = child };
				states.Add(state);

				var name = child.ProductionGroup.ToLowerInvariant();
				child.Get<ImageWidget>("ICON").GetImageName = () =>
					child.IsDisabled() ? name + "-disabled" :
					tabs.QueueGroup == child.ProductionGroup ? name + "-selected" :
					IsGrey(state) ? name + "-blink" : name;
			}
		}

		static bool IsGrey(GroupState state)
		{
			var t = Game.RunTime - state.BlinkStart;
			if (state.BlinkStart < 0 || t < 0 || t / PulseMilliseconds % 2 != 0)
				return false;

			// A finished building blinks without end. A unit blinks once.
			return state.Armed || t < PulseMilliseconds;
		}

		public override void Tick()
		{
			var now = Game.RunTime;
			foreach (var state in states)
			{
				var group = tabs.Groups[state.Button.ProductionGroup];
				var items = group.Tabs.SelectMany(t => t.Queue.AllQueued()).ToList();
				var doneCount = items.Count(i => i.Done);

				// A unit leaves the queue the moment it is finished, so a button also blinks once when an almost finished item is gone.
				var produced = state.NearlyDone.Any(kv => kv.Value && !items.Contains(kv.Key));
				state.NearlyDone = items.ToDictionary(i => i, i => i.Done || i.RemainingTime <= 2);

				// The player sees the tab (selected) or cannot use it (red): no blink, and the old alert is forgotten.
				if (tabs.QueueGroup == state.Button.ProductionGroup || state.Button.IsDisabled())
				{
					state.Armed = false;
					state.BlinkStart = -1;
					state.DoneCount = doneCount;
					continue;
				}

				if (produced || doneCount > state.DoneCount)
				{
					state.BlinkStart = now;
					if (doneCount > 0)
						state.Armed = true;
				}

				if (doneCount == 0)
					state.Armed = false;

				state.DoneCount = doneCount;
			}
		}
	}
}
