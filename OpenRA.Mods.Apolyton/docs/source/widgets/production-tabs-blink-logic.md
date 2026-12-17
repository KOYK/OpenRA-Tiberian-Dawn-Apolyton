# ProductionTabsBlinkLogic

Widget logic that picks the picture of the seven production tab buttons (Buildings, Support, Infantry, Vehicles, Aircraft, Ships, Research) in the sidebar. It goes after `ProductionTabsLogic` on the `ProductionTabs` widget and replaces its icon choice.

```yaml
ProductionTabs@PRODUCTION_TABS:
	Logic: ProductionTabsLogic, ProductionTabsBlinkLogic
```

## Pictures

The images come from the collection `production-icons` in `mods/tda/chrome.yaml`. `<name>` is the production group in lower case (`building`, `defence`, `infantry`, `vehicle`, `aircraft`, `ship`, `research`).

| Image | Shown when |
| --- | --- |
| `<name>` (green) | The tab can be used. |
| `<name>-disabled` (red) | Nothing can be built in this group. |
| `<name>-selected` (yellow) | This tab is the selected one. |
| `<name>-blink` (grey) | Short flash of a green tab, see below. |

Only green tabs blink. A red or a selected tab never does.

## When a tab blinks

* A building or defence structure is finished and waits to be placed: the tab pulses without end until the player selects the tab. Selecting it counts as seen and stops the pulsing. The next finished item starts it again.
* A unit is produced: the tab pulses once. Selecting the tab also clears it.

One pulse is grey for 0.4 seconds, then green for 0.4 seconds (`PulseMilliseconds` in `Widgets/ProductionTabsBlinkLogic.cs`).

## Art

The grey pictures come from the row *Blink* of `uibits/buildmenu.png`. They sit in `gui.png`, `gui-2x.png` and `gui-3x.png` below the build content (see `temp/gui-atlas/extra.py`).
