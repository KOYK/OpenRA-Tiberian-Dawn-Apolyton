# Apolyton Documentation

## Introduction

`Apolyton.dll` holds the custom code of the Tiberian Dawn Apolyton mod (`mods/tda`). It adds traits and widget logic on top of the unchanged OpenRA release `release-20250330`. Nothing in `engine/` is edited: everything here is loaded through the mod's own assembly list.

The source lives in the folder `OpenRA.Mods.Apolyton/` at the repo root (namespaces `OpenRA.Mods.Apolyton.*`). The assembly is called `Apolyton`. The build output is `engine/bin/Apolyton.dll`, loaded by `mods/tda/mod.yaml`:

```yaml
Assemblies: OpenRA.Mods.Common.dll, OpenRA.Mods.Cnc.dll, OpenRA.Mods.D2k.dll, Apolyton.dll
```

This documentation explains each trait and widget logic class of the DLL: what it does, how it works, its keys and examples. It is written for mod authors who edit the yaml files. A trait is used in yaml by its class name without the `Info` suffix. Every page has the same parts: a short description, a yaml example, how it works, the keys, and more examples.

### How to read the key lines

Every key is written the way it appears in the yaml, with the actor it belongs to in front:

`[Player]►Diplomacy.RequestTimeoutSeconds:` *(integer, seconds)*

* The part in brackets is the actor the trait goes on. `[Player]` is the player actor, which also carries lobby options and victory conditions.
* The text in parentheses is the value type.
* Colors are written `R, G, B` (0 to 255).

### Building

Use `make all` on Windows (or `make` on Linux). The strict build used for checking is
`dotnet build OpenRA.Mods.Apolyton/OpenRA.Mods.Apolyton.csproj -c Debug -warnaserror -p:NuGetAudit=false`.

## Table of Contents

* **Alliances and victory**
  * [Diplomacy](traits/diplomacy.md): in-game alliances, the lobby option Alliances, Permanent alliances, Allied victory
  * [DiplomacyVictoryConditions](traits/diplomacy-victory-conditions.md): the win rule that follows changing alliances
  * [AllianceBotModule](traits/alliance-bot-module.md): how bots send and answer alliance requests
* **Look and feel**
  * [RelationshipSelectionDecorations](traits/relationship-selection-decorations.md): selection box colors by relationship
  * [DiplomacyLogic](widgets/diplomacy-logic.md): the Diplomacy panel in the game screen
  * [ProductionTabsBlinkLogic](widgets/production-tabs-blink-logic.md): pictures and blinking of the production tab buttons
* [Glossary](glossary.md)
