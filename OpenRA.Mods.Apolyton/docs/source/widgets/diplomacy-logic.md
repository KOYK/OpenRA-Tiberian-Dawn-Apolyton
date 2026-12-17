# DiplomacyLogic

Widget logic for the Diplomacy panel in `mods/tda/chrome/ingame.yaml`. It lists every other player who can take part, with buttons to propose, accept, cancel, break, give and make permanent, plus the **Allied victory** checkbox for the local player. It is used by the container `DIPLOMACY`.

```yaml
Container@DIPLOMACY:
	Logic: DiplomacyLogic
```


The whole container is hidden when the local player cannot take part (spectator, observer) or when the lobby option **Alliances** is off (see [Diplomacy](../traits/diplomacy.md#lobby-option-alliances)).

## Widget ids

| Id | Type | Purpose |
| --- | --- | --- |
| `DIPLOMACY_BUTTON` | Button | Opens and closes the panel. |
| `DIPLOMACY_PANEL` | Container | The panel itself. Starts hidden. |
| `PLAYER_LIST` | ScrollPanel | Holds one row per player. |
| `ROW_TEMPLATE` | Container | Row that is cloned for each player. |
| `ALLIED_VICTORY` | Checkbox | The local player's Allied victory box. |
| `CLOSE` | Button | Closes the panel. |

Children of `ROW_TEMPLATE`:

| Id | Type | Purpose |
| --- | --- | --- |
| `NAME` | Label | Player name in the player's color. |
| `STATUS` | Label | Enemy, Request sent, Asks for an alliance, Allied, Permanent sent, Wants permanent, Permanent. |
| `MAIN` | Button | Ally, Cancel, Accept or Break, depending on the state. Disabled for a permanent alliance. |
| `GIVE` | Button | Gives the selected own actors to the player, except actors with a `BuildLimit`. Disabled unless allied. |
| `PERMANENT` | Button | Asks for a permanent alliance. Disabled unless allied, and after it was clicked. Has a tooltip. |
| `DECLINE` | Button | Only visible while a request from that player is waiting. |

Texts come from the fluent keys listed in [Diplomacy](../traits/diplomacy.md#fluent-keys).

## What the panel shows

| State towards that player | `STATUS` | `MAIN` button | `PERMANENT` | `DECLINE` |
| --- | --- | --- | --- | --- |
| Enemy | Enemy | Ally | disabled | hidden |
| You sent a request | Request sent | Cancel | disabled | hidden |
| They sent a request | Asks for an alliance | Accept | disabled | visible |
| Allied | Allied | Break | enabled | hidden |
| Allied, you clicked Permanent | Permanent sent | Break | disabled | hidden |
| Allied, they clicked Permanent | Wants permanent | Break | enabled | hidden |
| Permanent | Permanent | disabled | disabled | hidden |

The **Allied victory** checkbox changes only the local player's own value.

## Example

The row template from `mods/tda/chrome/ingame.yaml` has the children above. To add another button to a row, add a child to `ROW_TEMPLATE` and look it up in `DiplomacyLogic.cs`:

```yaml
Container@ROW_TEMPLATE:
	Children:
		Button@PERMANENT:
			X: 415
			Y: 2
			Width: 90
			Height: 26
			Font: TinyBold
			Text: button-diplomacy-permanent
			TooltipText: button-diplomacy-permanent.tooltip
			TooltipContainer: TOOLTIP_CONTAINER
```
