# RelationshipSelectionDecorations

Same as the engine's `SelectionDecorations`, but the selection box color depends on who owns the selected actor, as seen by the viewing player (the render player, or the local player). Replaces `SelectionDecorations` on the actors in `rules.yaml`. All keys of `SelectionDecorations` still work.

```yaml
MCV:
	RelationshipSelectionDecorations:
		AllySelectionBoxColor: 0, 0, 255
```


## Keys

`[Actor]►RelationshipSelectionDecorations.OwnSelectionBoxColor:` *(color, default `0, 255, 0`)*
: Actors of the viewing player. Green.

`[Actor]►RelationshipSelectionDecorations.AllySelectionBoxColor:` *(color, default `0, 0, 255`)*
: Actors of an ally. Blue.

`[Actor]►RelationshipSelectionDecorations.EnemySelectionBoxColor:` *(color, default `255, 60, 60`)*
: Actors of an enemy. Red.

`[Actor]►RelationshipSelectionDecorations.NeutralSelectionBoxColor:` *(color, default `255, 255, 0`)*
: Actors of neutral players. Yellow.

Alliances made with [Diplomacy](diplomacy.md) change the box color at once, because the relationship is read every frame.

## Examples

In `mods/tda/rules.yaml` the trait sits on the base actor, so every selectable actor inherits it:

```yaml
^Infantry:
	RelationshipSelectionDecorations:
```

An actor that must not show a box (a decoration field in the mod):

```yaml
^CivField:
	-Selectable:
	-RelationshipSelectionDecorations:
```

A special actor with its own colors (all other `SelectionDecorations` keys still work):

```yaml
MCV:
	RelationshipSelectionDecorations:
		OwnSelectionBoxColor: 255, 255, 255
		AllySelectionBoxColor: 0, 200, 255
```

### Walkthrough

You select an enemy tank: red box. You and its owner accept an alliance with [Diplomacy](diplomacy.md): the same tank shows a blue box from the next frame on, because the color is read from the current relationship every frame. If the alliance ends, the box turns red again.
