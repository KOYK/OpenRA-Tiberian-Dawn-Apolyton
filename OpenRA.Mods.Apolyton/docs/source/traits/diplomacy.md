# Diplomacy

Lets players form and break one to one alliances during the game. A player can have one living ally at a time; when that ally has lost, a new alliance is possible. Changes the engine's relationship masks of both players in the same step, so allies stop attacking each other, share vision and no longer block each other. Goes on the `Player` actor. Used by [AllianceBotModule](alliance-bot-module.md), [DiplomacyVictoryConditions](diplomacy-victory-conditions.md) and [DiplomacyLogic](../widgets/diplomacy-logic.md).

```yaml
Player:
	Diplomacy:
		RequestTimeoutSeconds: 120
```


## Lobby option Alliances

`[Player]►Diplomacy.CheckboxEnabled:` *(boolean, default `false`)*

Adds the lobby checkbox **Alliances** (option id `alliances`). When it is off the Diplomacy button is hidden and every Diplomacy order is ignored, so alliances can only come from the lobby teams.

`[Player]►Diplomacy.CheckboxLabel:` *(fluent key, default `checkbox-alliances.label`)*

`[Player]►Diplomacy.CheckboxDescription:` *(fluent key, default `checkbox-alliances.description`)*

`[Player]►Diplomacy.CheckboxLocked:` *(boolean, default `false`)*
: Prevents the host from changing the checkbox.

`[Player]►Diplomacy.CheckboxVisible:` *(boolean, default `true`)*

`[Player]►Diplomacy.CheckboxDisplayOrder:` *(integer, default `9`)*

## Requests

`[Player]►Diplomacy.RequestTimeoutSeconds:` *(integer, seconds of game time, default `120`)*

An unanswered request ends after this many seconds. If both players send a request to each other, it counts as accepted.

A player can never be allied with every other living player. A request or an accept that would do that is ignored and the player gets a message, so the last player always stays out. The Diplomacy button of that player is greyed. The bots follow the same rule.

When a player declines a request, the bot that sent it does not ask that player again (`HasDeclined`). When an alliance with a bot forms, the requests of all other bots to either side are dropped.

Orders (all synced, so they work in multiplayer and replays):

| Order | Meaning |
| --- | --- |
| `DiplomacyRequest` | Ask the target player for an alliance. |
| `DiplomacyCancel` | Take back your own request. |
| `DiplomacyAccept` | Accept a request you received. |
| `DiplomacyDecline` | Decline a request you received. |
| `DiplomacyBreak` | End an alliance. Refused for a permanent alliance. |
| `DiplomacyGive` | Give the selected own actors to an ally. Refused unless allied. Actors with a `BuildLimit` in `Buildable` (Temple of Nod, Advanced Communications Center, HQs, missile silo and so on) are skipped. |
| `DiplomacyPermanent` | Ask to make the alliance permanent. |
| `DiplomacyAlliedVictory` | Set your own Allied victory box (`TargetString` `true` or `false`). |

Only players who can take part (playable, not spectating, not non-combatant) can use these orders.

## What happens when an alliance forms or ends

* The vision of both players is removed before the change and added again after it, so shared vision starts and stops at once.
* Pathfinding cells of both players are refreshed, so crushing and passing through units follows the new relationship.
* When an alliance ends, units of one player riding in a transport of the other player are removed from the game.
* Stance colors are refreshed.
* All requests between the two players are cleared.

## Allied victory

`[Player]►Diplomacy` keeps one boolean per player, shown as the checkbox **Allied victory** in the Diplomacy panel. It is ticked by default. [DiplomacyVictoryConditions](diplomacy-victory-conditions.md) reads it. The player can tick and untick it at any time, also with a permanent alliance.

## Permanent alliances

The button **Permanent** in a player's row asks to make the alliance with that player permanent. Both players have to click it. Until the second click the first player's status shows *Permanent sent* and the other player's shows *Wants permanent*. After both clicked:

* the alliance cannot be broken for the rest of the game,

A request that was only sent by one side is cleared when the alliance ends. A bot ([AllianceBotModule](alliance-bot-module.md)) has Permanent clicked towards every human ally as soon as they are allied, so the alliance with a bot becomes permanent the moment the human clicks **Permanent**.

## Fluent keys

All texts are in `mods/tda/fluent/chrome.ftl` under `## Diplomacy`: `button-diplomacy-*`, `label-diplomacy-*`, `notification-diplomacy-*`, `checkbox-diplomacy-allied-victory` and `checkbox-alliances`. The tooltip of Permanent is `button-diplomacy-permanent.tooltip`; line breaks in it are real line breaks in the `.ftl` value.

> **Note**
> The Lua and engine code that reads lobby teams (team chat, the time limit result) does not follow alliances made in the game.

## Examples

Default use in the mod (`mods/tda/rules.yaml`, on the `Player` actor). The lobby checkbox is off by default, so the host has to tick **Alliances**:

```yaml
Player:
	Diplomacy:
		RequestTimeoutSeconds: 120
```

Alliances switched on by default, and the host cannot turn them off (for a mod where in-game alliances are part of the rules):

```yaml
Player:
	Diplomacy:
		CheckboxEnabled: true
		CheckboxLocked: true
```

Short timeout, a request ends after 10 seconds:

```yaml
Player:
	Diplomacy:
		RequestTimeoutSeconds: 10
```

### Walkthrough

1. Player A clicks **Ally** in the row of player B. `DiplomacyRequest` is sent, A's row shows *Request sent*, B's row shows *Asks for an alliance*.
2. B clicks **Accept**. Both players become allies in the same step, vision is shared and the selection box of each other's units turns blue.
3. Both click **Permanent**. The alliance can no longer be broken and **Allied victory** is locked on.
4. If B had clicked **Decline**, or nobody answered within `RequestTimeoutSeconds` seconds, the request is cleared and nothing changes.
