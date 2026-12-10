# DiplomacyVictoryConditions

Replaces the engine's `ConquestVictoryConditions` on the `Player` actor. The engine version builds its list of opponents once, on the first tick, so an alliance formed during the game never counted and no team victory happened. This trait reads the relationships every tick. Everything else (objective, notifications, loss when no required units, time limit result) is copied from the engine trait.

```yaml
Player:
	DiplomacyVictoryConditions:
```


## Win rule

A player wins when all of these are true:

1. Every player who is not an ally and not non-combatant has lost.
2. There was at least one such opponent.
3. Every living ally of the player, and the player, has ticked **Allied victory** (see [Diplomacy](diplomacy.md#allied-victory)). If any living ally has it unticked, nobody wins yet and the allies have to break the alliance and fight on.

Allies who have already lost do not count. Every player checks this for themselves, so allies win in the same tick.

## Keys

`[Player]►DiplomacyVictoryConditions.Objective:` *(text, default `Destroy all opposition!`)*

`[Player]►DiplomacyVictoryConditions.NotificationDelay:` *(integer, milliseconds, default `1500`)*
: Delay before the win or loss message and sound.

`[Player]►DiplomacyVictoryConditions.SuppressNotifications:` *(boolean, default `false`)*

## Notes

* Needs `MissionObjectives` on the same actor.
* Campaign and coop rule files remove it with `-DiplomacyVictoryConditions:` (`rules/singleplayer-coop/`), exactly like the engine trait was removed before.
* The time limit result still uses the lobby team numbers, as in the engine.
* With the lobby option Alliances off, nobody can change Allied victory, so it stays ticked and the rule is the engine rule.

## Examples

Normal use in `mods/tda/rules.yaml`, replacing the engine trait on the `Player` actor (needs `MissionObjectives` next to it):

```yaml
Player:
	MissionObjectives:
	DiplomacyVictoryConditions:
```

Campaign and coop maps use scripted objectives, so their rule files remove it:

```yaml
Player:
	-DiplomacyVictoryConditions:
```

Different objective text and no win or loss message:

```yaml
Player:
	DiplomacyVictoryConditions:
		Objective: Defeat the other team!
		SuppressNotifications: true
```

### Walkthrough

Players A, B and C. A and B formed an alliance in the game, C is the enemy.

| What happens | Result |
| --- | --- |
| C loses all units. A and B both have **Allied victory** ticked. | A and B win in the same tick. |
| C loses all units. B has **Allied victory** unticked. | Nobody wins. B has to break the alliance with A, then A and B fight each other. |
| B already lost earlier, C loses. | Only A is checked. If A has the box ticked, A wins. |
| A and B are permanent allies, B has the box unticked. | Nobody wins. A permanent alliance cannot be broken, so B has to tick the box again. |
