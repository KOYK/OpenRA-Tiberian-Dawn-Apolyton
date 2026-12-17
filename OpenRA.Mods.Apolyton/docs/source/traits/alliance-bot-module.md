# AllianceBotModule

Lets a bot answer alliance requests from other players and send its own. Goes on the `Player` actor and needs [Diplomacy](diplomacy.md). It is switched on by a condition in `mods/tda/bots/bot_shared.yaml`. The bot also asks for alliances, see [Requests of the bot](#requests-of-the-bot).

```yaml
Player:
	AllianceBotModule:
		RequiresCondition: enable-all-bot
		ReactionDelay: 100
		DistanceActors: fact
```

## Requests of the bot

A bot without a living ally asks one player at a time, the closest living player who is not its ally and has no request open towards the bot:

* Human players are asked once `FirstRequestSeconds` (default `30`) of game time have passed.
* Other bots are asked only after a human player has made an alliance with anybody. From that moment it stays unlocked, even if the human alliance ends later. Only bots without a living ally are asked, and a bot waits for the answer of a bot before it asks the next one.
* After a request, the same player is not asked again for `RetrySeconds` (default `120`). An open request ends after `Diplomacy.RequestTimeoutSeconds` (default `120`).
* A player who declined the bot is never asked by that bot again.
* The bot never asks, and never accepts, an alliance that would make one of the two allied with every living player.
* When two bots ask each other in the same moment, the alliance forms at once (a crossed request).
* A player who has lost does not count as an ally, so a bot whose ally was defeated asks for a new alliance.

`[Player]►AllianceBotModule.FirstRequestSeconds:` *(integer, seconds, default `30`)*
: Game time before the bot sends its first request to a human.

`[Player]►AllianceBotModule.RetrySeconds:` *(integer, seconds, default `120`)*
: Pause before the bot asks the same player again.

## Answer rule

The bot works out its answer again for every request, at the moment it answers (after `ReactionDelay`). Nothing is remembered from an earlier request. It accepts only when all of these are true, otherwise it declines:

* neither the requester nor the bot has an ally of any kind (human or bot),
* the requester's score is equal to or higher than the bot's current score,
* the requester is closer to the bot than every other enemy is.

For the distance, only living players count. A player who has lost is ignored, so a dead neighbour no longer blocks an alliance. The requester has to be strictly closer: if another enemy is as close as the requester, the bot declines.

Distance between two players is the shortest distance in cells between any actor from `DistanceActors` of the one player and any of the other. A player who has no such actor cannot be measured: as a requester the bot declines, as another enemy that player is ignored. The bot needs one such actor of its own as well.

## Permanent and Allied victory

A bot always has its **Allied victory** box ticked, because nobody but the player themself can change it and a bot never does. A bot also always has **Permanent** clicked towards every human ally: it sends the Permanent request in the same moment the alliance forms. The human then sees *Wants permanent* in the row, and the alliance is locked immediately when the human clicks **Permanent**.

## Keys

`[Player]►AllianceBotModule.ReactionDelay:` *(integer, ticks, default `100`)*
: Time the bot waits before it answers.

`[Player]►AllianceBotModule.DistanceActors:` *(list of actor short names, default `fact`)*
: Actor types used to measure the distance. `fact` is the construction yard. The names are the short names from the rules, like in `ConstructionYardTypes` of the bot modules.

`[Player]►AllianceBotModule.RequiresCondition:` *(boolean expression)*
: Standard conditional trait key.

## Examples

Used in `mods/tda/bots/bot_shared.yaml`. The bot trait is active whenever a bot is enabled:

```yaml
Player:
	AllianceBotModule:
		RequiresCondition: enable-all-bot
		ReactionDelay: 100
		DistanceActors: fact
```

Measure with the base buildings of both factions, and let the bot think for 4 seconds (100 ticks):

```yaml
Player:
	AllianceBotModule:
		DistanceActors: fact, fact.nod, outpost
```

A bot type that never accepts (remove the trait for it):

```yaml
Player:
	-AllianceBotModule:
```

### Walkthrough

Players A (human), B (bot), C and D (both enemies of B and A). Construction yard distances to B: A 30 cells, C 55, D 70. Scores: A 120, B 100.

1. A asks B for an alliance. B waits `ReactionDelay` ticks.
2. Neither has an ally, A's score 120 is not below B's 100, and A at 30 is closer than C at 55 and D at 70. B accepts.
3. Had A's score been 90, B declines. Had C been at 30 cells too, B declines, because A is not closer than C.
4. If C has lost all its units before the request, C is ignored and only D counts.
5. A then clicks **Permanent**. The bot already asked, so the alliance is locked at once.
6. The same player asks again after a decline: B calculates everything again from the current game state.
7. If B is declined by a player, B never asks that player again.
