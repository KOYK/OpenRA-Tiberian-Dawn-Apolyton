## Every text of the engine common fluent files, rewritten for the pixel font (capital words and normal words). Do not edit by hand, see temp/bitmapfont/case.py

## Buttons
button-cancel = cancel
button-retry = retry
button-back = back
button-continue = continue
button-quit = quit

## Server Orders
notification-custom-rules = this map contains custom rules. game experience may change.
notification-map-bots-disabled = bots have been disabled on this map.
notification-two-humans-required = this server requires at least two human players to start a match.
notification-unknown-server-command = unknown server command: { $command }.
notification-admin-start-game = only the host can start the game.
notification-no-start-until-required-slots-full = unable to start the game until required slots are full.
notification-no-start-without-players = game cannot start without players.
notification-insufficient-enabled-spawn-points = unable to start the game until more spawn points are enabled.
notification-malformed-command = malformed { $command } command.
notification-state-unchanged-ready = cannot change state when marked as ready.
notification-invalid-faction-selected = invalid faction selected: { $faction }.
notification-state-unchanged-game-started = state cannot be changed once the game has started ({ $command }).
notification-requires-host = only the host can do that.
notification-invalid-bot-slot = cannot add bots to a slot with another client.
notification-invalid-bot-type = invalid bot type.
notification-admin-change-map = only the host can change the map.
notification-player-disconnected = { $player } has disconnected.
notification-team-player-disconnected = { $player } (team { $team }) has disconnected.
notification-observer-disconnected = { $player } (spectator) has disconnected.
notification-unknown-map = map was not found on server.
notification-searching-map = searching for map on the resource center...
notification-admin-change-configuration = only the host can change the configuration.
notification-changed-map = { $player } changed the map to { $map }.
notification-option-changed = { $player } changed { $name } to { $value }.
notification-you-were-kicked = you have been kicked from the server.
notification-admin-kicked = { $admin } kicked { $player } from the server.
notification-kicked = { $player } was kicked from the server.
notification-temp-ban = { $admin } temporarily banned { $player } from the server.
notification-admin-transfer-admin = only admins can transfer admin to another player.
notification-admin-move-spectators = only the host can move players to spectators.
notification-empty-slot = no one in that slot.
notification-move-spectators = { $admin } moved { $player } to spectators.
notification-nick-changed = { $player } is now known as { $name }.
notification-player-dropped = A player has been dropped after timing out.
notification-connection-problems = { $player } is experiencing connection problems.
notification-timeout-dropped = { $player } has been dropped after timing out.
notification-timeout-dropped-in =
    { $timeout ->
        [one] { $player } will be dropped in { $timeout } second.
       *[other] { $player } will be dropped in { $timeout } seconds.
    }
notification-error-game-started = the game has already started.
notification-requires-password = server requires a password.
notification-incorrect-password = incorrect password.
notification-incompatible-mod = server is running an incompatible mod.
notification-incompatible-version = server is running an incompatible version.
notification-incompatible-protocol = server is running an incompatible protocol.
notification-you-were-banned = you have been banned from the server.
notification-you-were-temp-banned = you have been temporarily banned from the server.
notification-game-full = the game is full.
notification-new-admin = { $player } is now the admin.
notification-option-locked = { $option } cannot be changed.
notification-invalid-configuration-command = invalid configuration command.
notification-admin-option = only the host can set that option.
notification-error-number-teams = could not parse the number of teams: { $raw }.
notification-admin-kick = only the host can kick players.
notification-kick-self = the host cannot kick themselves.
notification-kick-none = no one in that slot.
notification-no-kick-game-started = only spectators and defeated players can be kicked after the game has started.
notification-admin-clear-spawn = only admins can clear spawn points.
notification-spawn-occupied = you cannot occupy the same spawn point as another player.
notification-spawn-locked = the spawn point is locked to another player slot.
notification-admin-lobby-info = only the host can set lobby info.
notification-invalid-lobby-info = invalid lobby info sent.
notification-player-color-terrain = color was adjusted to be less similar to the terrain.
notification-player-color-player = color was adjusted to be less similar to another player.
notification-invalid-player-color = unable to determine a valid player color. A random color has been selected.
notification-invalid-error-code = failed to parse error message.
notification-master-server-connected = master server communication established.
notification-master-server-error = master server communication failed.
notification-game-offline = game has not been advertised online.
notification-no-port-forward = server port is not accessible from the internet.
notification-blacklisted-server-name = server name contains a blacklisted word.
notification-requires-authentication = server requires players to have an openra forum account.
notification-no-permission-to-join = you do not have permission to join this server.
notification-slot-closed = your slot was closed by the host.

## LobbySettingsNotification
notification-lobby-option = { $name }: { $value }.

## ServerOrders, UnitOrders
notification-joined = { $player } has joined the game.
notification-lobby-disconnected = { $player } has left.

## UnitOrders
notification-game-has-started = the game has started.
notification-game-saved = game saved.
notification-game-paused = the game has been paused by { $player }.
notification-game-unpaused = the game has been un-paused by { $player }.

## Server
notification-game-started = game started.

## PlayerMessageTracker
notification-chat-temp-disabled =
    { $remaining ->
        [one] chat is disabled. please try again in { $remaining } second.
       *[other] chat is disabled. please try again in { $remaining } seconds.
    }

## VoteKickTracker
notification-unable-to-start-a-vote = unable to start a vote.
notification-insufficient-votes-to-kick = insufficient votes to kick player { $kickee }.
notification-kick-already-voted = you have already voted.
notification-vote-kick-started = player { $kicker } has started a vote to kick player { $kickee }.
notification-vote-kick-in-progress = { $percentage }% of players have voted to kick player { $kickee }.
notification-vote-kick-ended = vote to kick player { $kickee } has failed.

## ActorEditLogic
label-duplicate-actor-id = duplicate actor ID
label-actor-id = enter an actor ID
label-actor-owner = owner

## ActorSelectorLogic
label-actor-type = type: { $actorType }

## CommonSelectorLogic
options-common-selector =
    .search-results = search results
    .all = all
    .multiple = multiple
    .none = none

## SaveMapLogic
label-unpacked-map = unpacked

dialog-save-map-failed =
    .title = failed to save map
    .prompt = see debug.log for details.
    .confirm = OK

dialog-overwrite-map-failed =
    .title = warning
    .prompt = by saving you will overwrite
    an already existing map.
    .confirm = save

dialog-overwrite-map-outside-edit =
    .title = warning
    .prompt = the map has been edited from outside the editor.
    by saving you may overwrite progress.
    .confirm = save

notification-save-current-map = saved current map.

## GameInfoLogic
menu-game-info =
    .objectives = objectives
    .briefing = briefing
    .options = options
    .debug = debug
    .chat = chat

## GameInfoObjectivesLogic, GameInfoStatsLogic
label-mission-in-progress = in progress
label-mission-accomplished = accomplished
label-mission-failed = failed

## GameInfoStatsLogic
label-client-state-disconnected = gone
label-mute-player = mute this player
label-unmute-player = unmute this player
button-kick-player = kick this player
button-vote-kick-player = vote to kick this player

dialog-kick =
    .title = kick { $player }?
    .prompt = this player will not be able to rejoin the game.
    .confirm = kick

dialog-vote-kick =
    .title = vote to kick { $player }?
    .prompt = this player will not be able to rejoin the game.
    .prompt-break-bots =
    { $bots ->
        [one] kicking the game admin will also kick  bot.
       *[other] kicking the game admin will also kick { $bots } bots.
    }
    .vote-start = start vote
    .vote-for = vote for
    .vote-against = vote against
    .vote-cancel = abstain

notification-vote-kick-disabled = vote kick is disabled on this server.

## GameTimerLogic
label-paused = paused
label-max-speed = max speed
label-replay-speed = { $percentage }% speed
label-replay-complete = { $percentage }% complete

## LobbyLogic, InGameChatLogic
label-chat-disabled = chat disabled
label-chat-availability =
    { $seconds ->
        [one] chat available in { $seconds } second...
       *[other] chat available in { $seconds } seconds...
    }

## LobbyLogic, ServerListLogic
label-bot-player = AI player

## IngameMenuLogic
menu-ingame =
    .leave = leave
    .abort = abort mission
    .restart = restart
    .surrender = surrender
    .load-game = load game
    .save-game = save game
    .music = music
    .settings = settings
    .return-to-map = return to map
    .resume = resume
    .save-map = save map
    .exit-map = exit map editor

dialog-leave-mission =
    .title = leave mission
    .prompt = leave this game and return to the menu?
    .confirm = leave
    .cancel = stay

dialog-restart-mission =
    .title = restart
    .prompt = are you sure you want to restart?
    .confirm = restart
    .cancel = stay

dialog-surrender =
    .title = surrender
    .prompt = are you sure you want to surrender?
    .confirm = surrender
    .cancel = stay

dialog-error-max-player =
    .title = error: max player count exceeded
    .prompt = there are too many players defined ({ $players }/{ $max }).
    .confirm = back

dialog-exit-map-editor =
    .title = exit map editor
    .prompt-unsaved = exit and lose all unsaved changes?
    .prompt-deleted = the map may have been deleted outside the editor
    .confirm-anyway = exit anyway
    .confirm = exit

dialog-play-map-warning =
    .title = warning
    .prompt = the map may have been deleted or contains
    errors that prevent it from being loaded.
    .cancel = okay

dialog-exit-to-map-editor =
    .title = leave mission
    .prompt = leave this game and return to the editor?
    .confirm = back to editor
    .cancel = stay

## IngamePowerBarLogic
## IngamePowerCounterLogic
label-power-usage = power usage: { $usage }/{ $capacity }
label-infinite-power = infinite

## IngameSiloBarLogic
## IngameCashCounterLogic
label-silo-usage = silo usage: { $usage }/{ $capacity }

## ObserverShroudSelectorLogic
options-shroud-selector =
    .all-players = all players
    .disable-shroud = disable shroud
    .other = other

## ObserverStatsLogic
options-observer-stats =
    .none = information: none
    .basic = basic
    .economy = economy
    .production = production
    .support-powers = support powers
    .combat = combat
    .army = army
    .earnings-graph = earnings (graph)
    .army-graph = army (graph)

## WorldTooltipLogic
label-unrevealed-terrain = unrevealed terrain

## DownloadPackageLogic
label-downloading = downloading { $title }
label-fetching-mirror-list = fetching list of mirrors...
label-downloading-from = downloading from { $host } { $received } { $suffix }
label-downloading-from-progress = downloading from { $host } { $received } / { $total } { $suffix } ({ $progress }%)
label-unknown-host = unknown host
label-download-failed = download failed
label-verifying-archive = verifying archive...
label-archive-validation-failed = archive validation failed
label-extracting-archive = extracting...
label-extracting-archive-entry = extracting { $entry }
label-archive-extraction-failed = archive extraction failed
label-mirror-selection-failed = online mirror is not available. please install from an original disc.

## InstallFromSourceLogic
label-detecting-sources = detecting drives
label-checking-sources = checking sources
label-searching-source-for = searching for { $title }
label-content-package-installation = select which content packages you want to install:
label-game-sources = game sources
label-digital-installs = digital installs
label-game-content-not-found = game content not found
label-alternative-content-sources = please insert or install one of the following content sources:
label-installing-content = installing content
label-copying-filename = copying { $filename }
label-copying-filename-progress = copying { $filename } ({ $progress }%)
label-installation-failed = installation failed
label-check-install-log = refer to install.log in the logs directory for details.
label-extracting-filename = extracting { $filename }
label-extracting-filename-progress = extracting { $filename } ({ $progress }%)

## ModContentLogic
button-manual-install = manual install

## KickClientLogic
dialog-kick-client =
    .prompt = kick { $player }?

## KickSpectatorsLogic
dialog-kick-spectators =
    .prompt =
    { $count ->
        [one] are you sure you want to kick one spectator?
       *[other] are you sure you want to kick { $count } spectators?
    }

## LobbyLogic
options-slot-admin =
    .add-bots = add
    .remove-bots = remove
    .configure-bots = configure bots
    .teams-count = { $count } teams
    .humans-vs-bots = humans vs bots
    .free-for-all = free for all
    .configure-teams = configure teams

## LobbyLogic, InGameChatLogic
button-general-chat = all
button-team-chat = team

## LobbyOptionsLogic, MissionBrowserLogic
label-not-available = not available

## LobbyUtils
options-lobby-slot =
    .slot = slot
    .open = open
    .closed = closed
    .bots = bots
    .bots-disabled = bots disabled

## MapPreviewLogic
label-connecting = connecting...
label-downloading-map = downloading { $size } kb
label-downloading-map-progress = downloading { $size } kb ({ $progress }%)
button-retry-install = retry install
button-retry-search = retry search
## also MapChooserLogic
label-created-by = created by { $author }

## SpawnSelectorTooltipLogic
label-disabled-spawn = disabled spawn
label-available-spawn = available spawn

## DisplaySettingsLogic
options-camera =
    .close = close
    .medium = medium
    .far = far
    .furthest = furthest

options-display-mode =
    .windowed = windowed
    .legacy-fullscreen = fullscreen (legacy)
    .fullscreen = fullscreen

label-video-display-index = display { $number }

options-status-bars =
    .standard = standard
    .show-on-damage = show on damage
    .always-show = always show

options-target-lines =
    .automatic = automatic
    .manual = manual
    .disabled = disabled

checkbox-frame-limiter = enable frame limiter ({ $fps } FPS

## HotkeysSettingsLogic
label-original-notice = the default is "{ $key }"
label-duplicate-notice = this is already used for "{ $key }" in the { $context } context
hotkey-context-any = any

## InputSettingsLogic
options-mouse-scroll-type =
    .disabled = disabled
    .standard = standard
    .inverted = inverted
    .joystick = joystick

## InputSettingsLogic, IntroductionPromptLogic
options-control-scheme =
    .classic = classic
    .modern = modern

## SettingsLogic
dialog-settings-save =
    .title = restart required
    .prompt = some changes will not be applied until
    the game is restarted.
    .cancel = continue

dialog-settings-restart =
    .title = restart now?
    .prompt = some changes will not be applied until
    the game is restarted. restart now?
    .confirm = restart now
    .cancel = restart later

dialog-settings-reset =
    .title = reset { $panel }
    .prompt = are you sure you want to reset
    all settings in this panel?
    .confirm = reset
    .cancel = cancel

## AssetBrowserLogic
label-all-packages = all packages
label-length-in-seconds = { $length } sec

## ConnectionLogic
label-connecting-to-endpoint = connecting to { $endpoint }...
label-could-not-connect-to-target = could not connect to { $target }
label-unknown-error = unknown error
label-password-required = password required
label-connection-failed = connection failed
notification-mod-switch-failed = failed to switch mod.

## GameSaveBrowserLogic
dialog-rename-save =
    .title = rename save
    .prompt = enter a new file name:
    .confirm = rename

dialog-delete-save =
    .title = delete selected game save?
    .prompt = delete '{ $save }'.
    .confirm = delete

dialog-delete-all-saves =
    .title = delete all game saves?
    .prompt =
    { $count ->
        [one] delete { $count } save.
       *[other] delete { $count } saves.
    }
    .confirm = delete all

notification-save-deletion-failed = failed to delete save file '{ $savePath }'. see the logs for details.

dialog-overwrite-save =
    .title = overwrite saved game?
    .prompt = overwrite { $file }?
    .confirm = overwrite

## MainMenuLogic
label-loading-news = loading news
label-news-retrieval-failed = failed to retrieve news: { $message }
label-news-parsing-failed = failed to parse news: { $message }
label-author-datetime = by { $author } at { $datetime }

## MapChooserLogic
label-all-maps = all maps
label-no-matches = no matches
label-player-count =
    { $players ->
        [one] { $players } player
       *[other] { $players } players
    }
label-map-size-huge = (huge)
label-map-size-large = (large)
label-map-size-medium = (medium)
label-map-size-small = (small)
label-map-searching-count =
    { $count ->
        [one] searching the openra resource center for { $count } map...
       *[other] searching the openra resource center for { $count } maps...
    }
label-map-unavailable-count =
    { $count ->
        [one] { $count } map was not found on the openra resource center
       *[other] { $count } maps were not found on the openra resource center
    }

notification-map-deletion-failed = failed to delete map '{ $map }'. see the debug.log file for details.

dialog-delete-map =
    .title = delete map
    .prompt = delete the map '{ $title }'?
    .confirm = delete

dialog-delete-all-maps =
    .title = delete maps
    .prompt = delete all maps on this page?
    .confirm = delete

options-order-maps =
    .player-count = players
    .title = title
    .date = date
    .size = size

## MissionBrowserLogic
dialog-no-video =
    .title = video not installed
    .prompt = the game videos can be installed from the
    "manage content" menu in the mod chooser.
    .cancel = back

dialog-cant-play-video =
    .title = unable to play video
    .prompt = something went wrong during video playback.
    .cancel = back

## MusicPlayerLogic
label-sound-muted = audio has been muted in settings.
label-no-song-playing = no song is playing

## MuteHotkeyLogic
label-audio-muted = audio muted.
label-audio-unmuted = audio unmuted.

## PlayerProfileLogic
label-loading-player-profile = loading player profile...
label-loading-player-profile-failed = failed to load player profile.

## ProductionTooltipLogic, EncyclopediaLogic
label-requires = requires { $prerequisites }.

## ReplayBrowserLogic
label-duration = duration: { $time }

options-replay-type =
    .singleplayer = singleplayer
    .multiplayer = multiplayer

options-winstate =
    .victory = victory
    .defeat = defeat

options-replay-date =
    .today = today
    .last-week = last  days
    .last-fortnight = last  days
    .last-month = last  days

options-replay-duration =
    .very-short = under  min
    .short = short  min)
    .medium = medium  min)
    .long = long  min)

dialog-rename-replay =
    .title = rename replay
    .prompt = enter a new file name:
    .confirm = rename

dialog-delete-replay =
    .title = delete selected replay?
    .prompt = delete replay { $replay }?
    .confirm = delete

dialog-delete-all-replays =
    .title = delete all selected replays?
    .prompt =
    { $count ->
        [one] delete { $count } replay.
       *[other] delete { $count } replays.
    }
    .confirm = delete all

notification-replay-deletion-failed = failed to delete replay file '{ $file }'. see the debug.log file for details.

## ReplayUtils
-incompatible-replay-recorded = it was recorded with

dialog-incompatible-replay =
    .title = incompatible replay
    .prompt = replay metadata could not be read.
    .confirm = OK
    .prompt-unknown-version = { -incompatible-replay-recorded } an unknown version.
    .prompt-unknown-mod = { -incompatible-replay-recorded } an unknown mod.
    .prompt-unavailable-mod = { -incompatible-replay-recorded } an unavailable mod: { $mod }.
    .prompt-incompatible-version = { -incompatible-replay-recorded } an incompatible version:
    { $version }.
    .prompt-unavailable-map = { -incompatible-replay-recorded } an unavailable map:
    { $map }.

# SelectUnitsByTypeHotkeyLogic
nothing-selected = nothing selected.

## SelectUnitsByTypeHotkeyLogic, SelectAllUnitsHotkeyLogic
selected-units-across-screen =
    { $units ->
        [one] selected one unit across screen.
       *[other] selected { $units } units across screen.
    }

selected-units-across-map =
    { $units ->
        [one] selected one unit across map.
       *[other] selected { $units } units across map.
    }

## ServerCreationLogic
label-internet-server-nat-A = internet server UPNPNATPMP
label-internet-server-nat-B-enabled = enabled
label-internet-server-nat-B-not-supported = not supported
label-internet-server-nat-B-disabled = disabled
label-internet-server-nat-C = ):

label-local-server = local server:

dialog-server-creation-failed =
    .prompt = could not listen on port { $port }.
    .prompt-port-used = check if the port is already being used.
    .prompt-error = error is: "{ $message }" ({ $code }).
    .title = server creation failed
    .cancel = back

## ServerListLogic
label-players-online-count =
    { $players ->
        [one] { $players } player online
       *[other] { $players } players online
    }

label-search-status-failed = failed to query server list.
label-search-status-no-games = no games found. try changing filters.
label-no-server-selected = no server selected

label-map-status-searching = searching...
label-map-classification-unknown = unknown map

label-players-count =
    { $players ->
        [0] no players
        [one] one player
       *[other] { $players } players
    }

label-bots-count =
    { $bots ->
        [0] no bots
        [one] one bot
       *[other] { $bots } bots
    }

## ServerListLogic, ReplayBrowserLogic, ObserverShroudSelectorLogic
label-players = players

## ServerListLogic, GameInfoStatsLogic
label-spectators = spectators
label-spectators-count =
    { $spectators ->
        [0] no spectators
        [one] one spectator
       *[other] { $spectators } spectators
    }

## ServerlistLogic, GameInfoStatsLogic, ObserverShroudSelectorLogic, SpawnSelectorTooltipLogic, ReplayBrowserLogic
label-team-name = team { $team }
label-no-team = no team

label-playing = playing
label-waiting = waiting

label-other-players-count =
    { $players ->
        [one] one other player
       *[other] { $players } other players
    }

label-in-progress-for =
    { $minutes ->
        [0] in progress for less than a minute.
        [one] in progress for { $minutes } minute.
       *[other] in progress for { $minutes } minutes.
    }

label-password-protected = password protected
label-waiting-for-players = waiting for players
label-server-shutting-down = server shutting down
label-unknown-server-state = unknown server state

## Game
notification-saved-screenshot = saved screenshot { $filename }

## ChatCommands
notification-invalid-command = { $name } is not a valid command.

## DebugVisualizationCommands
description-combat-geometry = toggles combat geometry overlay.
description-render-geometry = toggles render geometry overlay.
description-screen-map-overlay = toggles screen map overlay.
description-depth-buffer = toggles depth buffer overlay.
description-actor-tags-overlay = toggles actor tags overlay.

## DevCommands
notification-cheats-disabled = cheats are disabled.
notification-invalid-cash-amount = invalid cash amount.
description-toggle-visibility = toggles visibility checks and minimap.
description-give-cash = gives the default or specified amount of money.
description-give-cash-all = gives the default or specified amount of money to all players and AI
description-instant-building = toggles instant building.
description-build-anywhere = toggles the ability to build anywhere.
description-unlimited-power = toggles infinite power.
description-enable-tech = toggles the ability to build everything.
description-fast-charge = toggles near-instant support power charging.
description-dev-cheat-all = toggles all cheats and gives you some cash for your trouble.
description-dev-crash = crashes the game.
description-levelup-actor = adds a specified number of levels to the selected actors.
description-player-experience = adds a specified amount of player experience to the owner(s) of selected actors.
description-power-outage = causes a 5-second power outage for the owner(s) of selected actors.
description-kill-selected-actors = kills selected actors.
description-dispose-selected-actors = disposes selected actors.

## HelpCommands
notification-available-commands = here are the available commands:
description-no-description = no description available.
description-help-description = provides useful info about various commands.

## PlayerCommands
description-pause-description = pause or unpause the game.
description-surrender-description = self-destruct everything and lose the game.

## DeveloperMode
notification-cheat-used = cheat used: { $cheat } by { $player }{ $suffix }.

## CustomTerrainDebugOverlay
description-custom-terrain-debug-overlay = toggles the custom terrain debug overlay.

## CellTriggerOverlay
description-cell-triggers-overlay = toggles the script triggers overlay.

## ExitsDebugOverlay
description-exits-overlay = displays exits for factories.

## HierarchicalPathFinderOverlay
description-hpf-debug-overlay = toggles the hierarchical pathfinder overlay.

## PathFinderOverlay
description-path-debug-overlay = toggles a visualization of path searching.

## TerrainGeometryOverlay
description-terrain-geometry-overlay = toggles the terrain geometry overlay.

## MapOptions, MissionBrowserLogic
options-game-speed =
    .slowest = slowest
    .slower = slower
    .normal = normal
    .fast = fast
    .faster = faster
    .fastest = fastest

## TimeLimitManager
options-time-limit =
    .no-limit = no limit
    .options =
        { $minutes ->
            [one] { $minutes } minute
           *[other] { $minutes } minutes
        }

notification-time-limit-expired = time limit has expired.

## EditorActorBrush
notification-added-actor = added { $name } ({ $id })

## EditorCopyPasteBrush
notification-copied-tiles =
    { $amount ->
       [one] copied one tile
      *[other] copied { $amount } tiles
    }

## EditorDefaultBrush
notification-selected-area = selected area { $x },{ $y } ({ $width },{ $height })
notification-removed-area = removed area { $x },{ $y } ({ $width },{ $height })
notification-selected-actor = selected actor { $id }
notification-cleared-selection = cleared selection
notification-removed-actor = removed { $name } ({ $id })
notification-removed-resource = removed { $type }
notification-moved-actor = moved { $id } from { $x1 },{ $y1 } to { $x2 },{ $y2 }

## EditorResourceBrush
notification-added-resource =
    { $amount ->
       [one] added one cell of { $type }
      *[other] added { $amount } cells of { $type }
    }

## EditorTileBrush
notification-added-tile = added tile { $id }
notification-filled-tile = filled with tile { $id }

## EditorMarkerLayerBrush
notification-added-marker-tiles =
    { $amount ->
       [one] added one marker tile of type { $type }
      *[other] added { $amount } marker tiles of type { $type }
    }
notification-removed-marker-tiles =
    { $amount ->
       [one] removed one marker tile
      *[other] removed { $amount } marker tiles
    }
notification-cleared-selected-marker-tiles = cleared { $amount } marker tiles of type { $type }
notification-cleared-all-marker-tiles = cleared { $amount } marker tiles

## EditorActionManager
notification-opened = opened

## MapOverlaysLogic
mirror-mode =
    .none = none
    .flip = flip
    .rotate = rotate

## ActorEditLogic
notification-edited-actor = edited { $name } ({ $id })
notification-edited-actor-id = edited { $name } ({ $old-id }-> { $new-id })

## ConquestVictoryConditions, StrategicVictoryConditions
notification-player-is-victorious = { $player } is victorious.
notification-player-is-defeated = { $player } is defeated.

## OrderManager
notification-desync-compare-logs = out of sync in frame { $frame }.
    compare syncreport.log with other players.

## SupportPowerTimerWidget
support-power-timer = { $player }'s { $support-power }: { $time }

## WidgetUtils
label-win-state-won = won
label-win-state-lost = lost

## Player
enumerated-bot-name =
    { $name } { $number ->
       *[zero] {""}
        [other] { $number }
    }

## ModifiersExts
keycode-modifier =
    .alt = alt
    .ctrl = ctrl
    .meta = meta
    .cmd = cmd
    .shift = shift
    .none = none

## KeycodeExts
keycode =
    .unknown = undefined
    .return = return
    .escape = escape
    .backspace = backspace
    .tab = tab
    .space = space
    .exclaim = !
    .quotedbl = "
    .hash = #
    .percent = %
    .dollar = $
    .ampersand = &
    .quote = '
    .leftparen = (
    .rightparen = )
    .asterisk = *
    .plus = +
    .comma = ,
    .minus = -
    .period = .
    .slash = /
    .number_0 = 
    .number_1 = 
    .number_2 = 
    .number_3 = 
    .number_4 = 
    .number_5 = 
    .number_6 = 
    .number_7 = 
    .number_8 = 
    .number_9 = 
    .colon = :
    .semicolon = ;
    .less = <
    .equals = =
    .greater = >
    .question = ?
    .at = @
    .leftbracket = [
    .backslash = \
    .rightbracket = ]
    .caret = ^
    .underscore = _
    .backquote = `
    .a = A
    .b = B
    .c = C
    .d = D
    .e = E
    .f = F
    .g = G
    .h = H
    .i = I
    .j = J
    .k = K
    .l = L
    .m = M
    .n = N
    .o = O
    .p = P
    .q = Q
    .r = R
    .s = S
    .t = T
    .u = U
    .v = V
    .w = W
    .x = X
    .y = Y
    .z = Z
    .capslock = capslock
    .f1 = F
    .f2 = F
    .f3 = F
    .f4 = F
    .f5 = F
    .f6 = F
    .f7 = F
    .f8 = F
    .f9 = F
    .f10 = F
    .f11 = F
    .f12 = F
    .printscreen = printscreen
    .scrolllock = scrolllock
    .pause = pause
    .insert = insert
    .home = home
    .pageup = pageup
    .delete = delete
    .end = end
    .pagedown = pagedown
    .right = right
    .left = left
    .down = down
    .up = up
    .numlockclear = numlock
    .kp_divide = keypad /
    .kp_multiply = keypad *
    .kp_minus = keypad -
    .kp_plus = keypad +
    .kp_enter = keypad enter
    .kp_1 = keypad 
    .kp_2 = keypad 
    .kp_3 = keypad 
    .kp_4 = keypad 
    .kp_5 = keypad 
    .kp_6 = keypad 
    .kp_7 = keypad 
    .kp_8 = keypad 
    .kp_9 = keypad 
    .kp_0 = keypad 
    .kp_period = keypad .
    .application = application
    .power = power
    .kp_equals = keypad =
    .f13 = F
    .f14 = F
    .f15 = F
    .f16 = F
    .f17 = F
    .f18 = F
    .f19 = F
    .f20 = F
    .f21 = F
    .f22 = F
    .f23 = F
    .f24 = F
    .execute = execute
    .help = help
    .menu = menu
    .select = select
    .stop = stop
    .again = again
    .undo = undo
    .cut = cut
    .copy = copy
    .paste = paste
    .find = find
    .mute = mute
    .volumeup = volumeup
    .volumedown = volumedown
    .kp_comma = keypad ,
    .kp_equalsas400 = keypad AS
    .alterase = alterase
    .sysreq = sysreq
    .cancel = cancel
    .clear = clear
    .prior = prior
    .return2 = return
    .separator = separator
    .out = out
    .oper = oper
    .clearagain = clear / again
    .crsel = crsel
    .exsel = exsel
    .kp_00 = keypad 
    .kp_000 = keypad 
    .thousandsseparator = thousandsseparator
    .decimalseparator = decimalseparator
    .currencyunit = currencyunit
    .currencysubunit = currencysubunit
    .kp_leftparen = keypad (
    .kp_rightparen = keypad )
    .kp_leftbrace = keypad {"{"}
    .kp_rightbrace = keypad {"}"}
    .kp_tab = keypad tab
    .kp_backspace = keypad backspace
    .kp_a = keypad A
    .kp_b = keypad B
    .kp_c = keypad C
    .kp_d = keypad D
    .kp_e = keypad E
    .kp_f = keypad F
    .kp_xor = keypad XOR
    .kp_power = keypad ^
    .kp_percent = keypad %
    .kp_less = keypad <
    .kp_greater = keypad >
    .kp_ampersand = keypad &
    .kp_dblampersand = keypad &&
    .kp_verticalbar = keypad |
    .kp_dblverticalbar = keypad ||
    .kp_colon = keypad :
    .kp_hash = keypad #
    .kp_space = keypad space
    .kp_at = keypad @
    .kp_exclam = keypad !
    .kp_memstore = keypad memstore
    .kp_memrecall = keypad memrecall
    .kp_memclear = keypad memclear
    .kp_memadd = keypad memadd
    .kp_memsubtract = keypad memsubtract
    .kp_memmultiply = keypad memmultiply
    .kp_memdivide = keypad memdivide
    .kp_plusminus = keypad +/-
    .kp_clear = keypad clear
    .kp_clearentry = keypad clearentry
    .kp_binary = keypad binary
    .kp_octal = keypad octal
    .kp_decimal = keypad decimal
    .kp_hexadecimal = keypad hexadecimal
    .lctrl = left ctrl
    .lshift = left shift
    .lalt = left alt
    .lgui = left GUI
    .rctrl = right ctrl
    .rshift = right shift
    .ralt = right alt
    .rgui = right GUI
    .mode = modeswitch
    .audionext = audionext
    .audioprev = audioprev
    .audiostop = audiostop
    .audioplay = audioplay
    .audiomute = audiomute
    .mediaselect = mediaselect
    .www = WWW
    .mail = mail
    .calculator = calculator
    .computer = computer
    .ac_search = AC search
    .ac_home = AC home
    .ac_back = AC back
    .ac_forward = AC forward
    .ac_stop = AC stop
    .ac_refresh = AC refresh
    .ac_bookmarks = AC bookmarks
    .brightnessdown = brightnessdown
    .brightnessup = brightnessup
    .displayswitch = displayswitch
    .kbdillumtoggle = kbdillumtoggle
    .kbdillumdown = kbdillumdown
    .kbdillumup = kbdillumup
    .eject = eject
    .sleep = sleep
    .mouse4 = mouse 
    .mouse5 = mouse 

## assetbrowser.yaml
label-assetbrowser-title = asset browser
label-assetbrowser-source-selector-desc = select asset source
dropdownbutton-assetbrowser-source-selector = folders
dropdownbutton-assetbrowser-asset-types-dropdown = asset types
label-assetbrowser-filename-desc = filter by name
label-assetbrowser-sprite-scale = scale:
label-assetbrowser-palette-desc = palette:
label-assetbrowser-sprite-bg-error = error displaying file. see assetbrowser.log for details.

## color-picker.yaml
button-color-chooser-random = random
button-color-chooser-store = store
button-color-chooser-mixer-tab = mixer
button-color-chooser-palette-tab = palette
label-preset-header = preset colors
label-custom-header = custom colors

## confirmation-dialogs.yaml
button-prompt-confirm = confirm
button-prompt-other = restart
button-text-input-prompt-accept = OK

## connection.yaml
label-connectionfailed-panel-password = password:
button-connectionfailed-panel-abort = abort
label-connecting-panel-title = connecting
button-connecting-panel-abort = abort
label-connection-switchmod-panel-title = switch mod
label-connection-switchmod-panel-desc = this server is running a different mod:
label-connection-switchmod-panel-desc2 = switch mods and join server?
button-connection-switchmod-panel-switch = switch
button-connection-switchmod-panel-abort = abort

## credits.yaml, mainmenu.yaml
label-openra = openra
label-credits-title = credits

## editor.yaml
label-new-map-bg-title = new map
label-new-map-bg-tileset = tileset:
label-new-map-bg-width = width:
label-new-map-bg-height = height:
button-new-map-bg-create = create

label-save-map-panel-heading = save map
label-save-map-panel-title = title:
label-save-map-panel-author = author:
label-save-map-panel-visibility = visibility:
dropdownbutton-save-map-panel-visibility-dropdown = map visibility
label-save-map-panel-directory = directory:
label-save-map-panel-filename = filename:
button-save-map-panel = save
label-actor-edit-panel-id = ID
button-container-ok = OK
label-tiles-bg-search = search:
label-bg-filter = filter:
label-actors-bg-search = search:
label-actor-bg-owner = owner:
label-area-selection = area selection
label-area-info = area info
label-selected-area-diagonal = diagonal:
label-selected-area-resources = resources:
label-selection-filters = filters
label-filter-terrain = terrain
label-filter-resources = resources
label-filter-actors = actors
label-tool-bg-category = tool:
button-marker-tiles-clear-current = clear current
button-marker-tiles-clear-all = clear all
label-marker-layer-num-sides = number of sides
label-marker-alpha = tile alpha
label-marker-mirror-mode = mirror mode
label-marker-axis-angle = axis angle

button-map-editor-tab-container-select-tooltip = selection
button-map-editor-tab-container-tiles-tooltip = tiles
button-map-editor-tab-container-overlays-tooltip = overlays
button-map-editor-tab-container-actors-tooltip = actors
button-map-editor-tab-container-tools-tooltip = tools
button-map-editor-tab-container-history-tooltip = history

button-delete-area =
    .label = delete
    .tooltip = remove everything in the selected area

button-delete-actor =
    .label = delete
    .tooltip = remove the selected actor

button-editor-world-root-options =
    .label = menu
    .tooltip = menu

button-editor-world-root-copy =
    .label = copy
    .tooltip = copy the selected area

button-editor-world-root-paste =
    .label = paste
    .tooltip = paste the saved area

button-editor-world-root-undo =
    .label = undo
    .tooltip = undo last step

button-editor-world-root-redo =
    .label = redo
    .tooltip = redo last step

dropdownbutton-editor-world-root-overlay-button = overlays
button-select-categories-buttons-all = all
button-select-categories-buttons-none = none

label-tool-marker-tiles = marker tiles

## gamesave-browser.yaml
label-gamesave-browser-panel-load-title = load game
label-gamesave-browser-panel-save-title = save game
label-gamesave-browser-panel-title = CREATE NEW FILE
button-gamesave-browser-panel-delete-all = delete all
button-gamesave-browser-panel-delete = delete
button-gamesave-browser-panel-rename = rename
button-gamesave-browser-panel-load = load
button-gamesave-browser-panel-save = save

## ingame-chat.yaml, ingame-infochat.yaml
button-chat-chrome-mode =
    .label = team
    .tooltip = toggle chat mode

## ingame-debug-hpf.yaml
dropdownbutton-hpf-overlay-locomotor = select locomotor
dropdownbutton-hpf-overlay-check = select blockedbyactor

## ingame-debug.yaml
label-debug-panel-title = debug options
checkbox-debug-panel-instant-build = instant build speed
checkbox-debug-panel-enable-tech = build everything
checkbox-debug-panel-build-anywhere = build anywhere
checkbox-debug-panel-unlimited-power = unlimited power
checkbox-debug-panel-instant-charge = instant charge time
checkbox-debug-panel-disable-visibility-checks = disable visibility checks
button-debug-panel-give-cash = give 
button-debug-panel-grow-resources = grow resources
button-debug-panel-give-exploration = clear shroud
button-debug-panel-reset-exploration = reset shroud
label-debug-panel-visualizations-title = visualizations
checkbox-debug-panel-show-unit-paths = show unit paths
checkbox-debug-panel-show-customterrain-overlay = show custom terrain
checkbox-debug-panel-show-actor-tags = show actor tags
checkbox-debug-panel-show-combatoverlay = show combat geometry
checkbox-debug-panel-show-geometry = show render geometry
checkbox-debug-panel-show-terrain-overlay = show terrain geometry
checkbox-debug-panel-show-screenmap = show screen map

## ingame-infoobjectives.yaml
label-mission-objectives = mission:

## ingame-infoscripterror.yaml
label-script-error-panel-desc-a = the map script has encountered a fatal error
label-script-error-panel-desc-b = the details of the error have been saved to lua.log in the logs directory.
label-script-error-panel-desc-c = please send this file to the map author so that they can fix this issue.

## ingame-infostats.yaml
label-mission-objective = mission:
checkbox-stats-objective = destroy all opposition!
label-stats-player = player
label-stats-faction = faction
label-stats-score = score
label-stats-actions = actions

## ingame-menu.yaml
label-menu-buttons-title = options

## lobby-kickdialogs.yaml
label-kick-client-dialog-text-a = you may also apply a temporary ban, preventing
label-kick-client-dialog-text-b = them from joining for the remainder of this game.
checkbox-kick-client-dialog-prevent-rejoining = temporarily ban
button-kick-client-dialog = kick
label-kick-spectators-dialog-title = kick spectators
button-kick-spectators-dialog-ok = ok
label-force-start-dialog-title = start game?
label-force-start-dialog-text-a = one or more players are not yet ready.
label-force-start-dialog-text-b = are you sure that you want to force start the game?
label-kick-warning-a = one or more clients are missing the selected
label-kick-warning-b = map, and will be kicked from the server.
button-force-start-dialog-start = start

## lobby-mappreview.yaml
label-map-incompatible-status-a = this map is not compatible
label-map-incompatible-status-b = with this version of openra
label-map-validating-status = validating...
button-map-download-available-install = install map
button-map-preview-update = update map
button-map-update-download-available-install = install map
label-map-preview-searching = searching openra resource center...
label-map-unavailable-a = this map was not found on the
label-map-unavailable-b = openra resource center
label-map-preview-error = an error occurred during installation
label-map-update-available-a = A new version of the map
label-map-update-available-b = was found on your computer

## lobby-music.yaml
label-music-controls-volume = volume:

## lobby-music.yaml, lobby.yaml, mainmenu.yaml
label-music-title = music

## lobby-music.yaml, musicplayer.yaml
label-music-controls-length = length
checkbox-music-controls-shuffle = shuffle
checkbox-music-controls-loop = loop
label-container-title = track
label-no-music-title = music not installed
label-no-music-desc-a = the game music can be installed
label-no-music-desc-b = from the "manage content" menu.

## lobby-options.yaml
label-lobby-options-bin-title = map options

## lobby-players.yaml
label-lobby-players-name = name
label-lobby-players-color = color
label-lobby-players-faction = faction
label-lobby-players-team = team
label-lobby-players-handicap = handicap
label-lobby-players-spawn = spawn
label-lobby-players-ready = ready
dropdownbutton-lobby-players-handicap-tooltip = A handicap decreases the combat effectiveness of the player's forces
button-lobby-players-join = play in this slot
label-lobby-players-spectator = spectator
checkbox-lobby-players-new-spectator-toggle = allow spectators?
button-lobby-players-spectate = spectate

## lobby-servers.yaml
image-lobby-servers-bin-password-protected-tooltip = requires password
image-lobby-servers-bin-requires-authentication-tooltip = requires openra forum account
dropdownbutton-lobby-servers-bin-filters = filter games

## lobby-servers.yaml, multiplayer-browser.yaml
label-container-server = server
label-container-players = players
label-container-location = location
label-container-status = status
label-notice-container-outdated-version = you are running an outdated version of OPENRA download the latest version from www.openra.net
label-notice-container-unknown-version = you are running an unrecognized version of OPENRA download the latest version from www.openra.net
label-notice-container-playtest-available = A preview of the next openra release is available for testing. download the playtest from www.openra.net

## lobby.yaml
dropdownbutton-server-lobby-slots = slot admin
button-server-lobby-reset-options = reset defaults
button-skirmish-tabs-players-tab = players
button-skirmish-tabs-options-tab = options
button-multiplayer-tabs-players-tab = players
button-multiplayer-tabs-options-tab = options
button-multiplayer-tabs-servers-tab = servers
button-server-lobby-changemap = change map

button-lobbychat-chat-mode =
    .label = team
    .tooltip = toggle chat mode

button-server-lobby-start-game = start game
button-server-lobby-disconnect = leave game

## mainmenu-prompts.yaml
label-mainmenu-introduction-prompt-title = establishing battlefield control
label-mainmenu-introduction-prompt-desc-a = welcome back commander! initialize combat parameters using the options below.
label-mainmenu-introduction-prompt-desc-b = additional options can be configured later from the settings menu.
label-mainmenu-system-info-prompt-title = establishing battlefield control
label-mainmenu-system-info-prompt-text-a = we would like to collect some system details that will help us optimize OPENRA
label-mainmenu-system-info-prompt-text-b = with your permission, the following anonymous data will be sent each game launch:
checkbox-mainmenu-system-info-prompt-sysinfo = send system information

## mainmenu-prompts.yaml, settings-display.yaml
label-profile-section-header = profile
label-player-container = player name:
label-playercolor-container-color = preferred color:
label-display-section-header = display
label-battlefield-camera-dropdown = battlefield camera:
label-ui-scale-dropdown = UI scale:
checkbox-cursordouble-container = increase cursor size

## mainmenu-prompts.yaml, settings-input.yaml
label-input-section-header = input
label-mouse-control-container = control scheme:
label-mouse-control-desc-classic-selection = - select units using the <left> mouse button
label-mouse-control-desc-classic-commands = - command units using the <left> mouse button
label-mouse-control-desc-classic-buildings = - place structures using the <left> mouse button
label-mouse-control-desc-classic-support = - target support powers using the <left> mouse button
label-mouse-control-desc-classic-zoom = - zoom the battlefield using the <scroll wheel>
label-mouse-control-desc-classic-zoom-modifier = - zoom the battlefield using MODIFIER + scroll wheel>
label-mouse-control-desc-classic-scroll-right = - pan the battlefield using the <right> mouse button
label-mouse-control-desc-classic-scroll-middle = - pan the battlefield using the <middle> mouse button
label-mouse-control-desc-classic-edgescroll = or by moving the cursor to the edge of the screen
label-mouse-control-desc-modern-selection = - select units using the <left> mouse button
label-mouse-control-desc-modern-commands = - command units using the <right> mouse button
label-mouse-control-desc-modern-buildings = - place structures using the <left> mouse button
label-mouse-control-desc-modern-support = - target support powers using the <left> mouse button
label-mouse-control-desc-modern-zoom = - zoom the battlefield using the <scroll wheel>
label-mouse-control-desc-modern-zoom-modifier = - zoom the battlefield using MODIFIER + scroll wheel>
label-mouse-control-desc-modern-scroll-right = - pan the battlefield using the <right> mouse button
label-mouse-control-desc-modern-scroll-middle = - pan the battlefield using the <middle> mouse button
label-mouse-control-desc-modern-edgescroll = or by moving the cursor to the edge of the screen
checkbox-edgescroll-container = screen edge panning

## mainmenu.yaml
label-singleplayer-title = singleplayer
button-extras-title = extras
button-main-menu-content = manage content
button-singleplayer-menu-skirmish = skirmish
button-singleplayer-menu-load = load
button-extras-menu-replays = replays
label-map-editor-title = map editor
button-extras-menu-assetbrowser = asset browser
button-map-editor-new-map = new map
button-map-editor-load-map = load map
dropdownbutton-news-bg-button = battlefield news
label-update-notice-a = you are running an outdated version of OPENRA
label-update-notice-b = download the latest version from www.openra.net

## mainmenu.yaml, missionbrowser.yaml
label-missions-title = missions

## mainmenu.yaml, multiplayer-browser.yaml
label-multiplayer-title = multiplayer

## mainmenu.yaml, settings.yaml
button-settings-title = settings

## map-chooser.yaml
label-mapchooser-panel-title = choose map
button-mapchooser-panel-system-maps-tab = official maps
button-mapchooser-panel-remote-maps-tab = server maps
button-mapchooser-panel-user-maps-tab = custom maps
label-filter-order-controls-desc = filter:
label-filter-order-controls-desc-joiner = in
label-filter-order-controls-orderby = order by:
button-mapchooser-panel-randommap = random map
button-mapchooser-panel-delete-map = delete map
button-mapchooser-panel-delete-all-maps = delete all maps
button-mapchooser-panel-ok = ok

## missionbrowser.yaml
button-missionbrowser-panel-start-briefing-video = watch briefing
button-missionbrowser-panel-stop-briefing-video = stop briefing
button-missionbrowser-panel-start-info-video = watch info video
button-missionbrowser-panel-stop-info-video = stop info video
button-missionbrowser-panel-play = play
button-missionbrowser-panel-mission-info = mission info
button-missionbrowser-panel-mission-options = options
dropdown-missionbrowser-difficulty =
    .label = difficulty
    .description = the difficulty of the mission

dropdown-missionbrowser-gamespeed = speed:
label-missionbrowser-normal-difficulty = normal

## multiplayer-browser.yaml
image-multiplayer-panel-password-protected-tooltip = requires password
image-multiplayer-panel-requires-authentication-tooltip = requires openra forum account
button-selected-server-join = join
dropdownbutton-multiplayer-panel-filters = filter games
button-multiplayer-panel-directconnect = direct IP
button-multiplayer-panel-create = create

## multiplayer-browserpanels.yaml
checkbox-multiplayer-filter-panel-waiting-for-players = waiting
checkbox-multiplayer-filter-panel-empty = empty
checkbox-multiplayer-filter-panel-password-protected = protected
checkbox-multiplayer-filter-panel-already-started = started
checkbox-multiplayer-filter-panel-incompatible-version = incompatible

## multiplayer-createserver.yaml
label-multiplayer-createserver-panel-title = create server
label-multiplayer-createserver-panel-server-name = server name:
label-multiplayer-createserver-panel-password = password:
label-multiplayer-createserver-panel-after-password = (optional)
label-multiplayer-createserver-panel-listen-port = port:
checkbox-multiplayer-createserver-panel-advertise = advertise online
label-notices-lan-advertising = - game will be advertised to the local area network only.
label-notices-lan-firewall = - you must manually configure your firewall to allow connections.
label-notices-lan-portforward-a = - players can connect using direct IP from the internet if you
label-notices-lan-portforward-b = manually configure port forwarding on your router.
label-notices-no-upnp-advertising = - game will be advertised to the local area network and internet.
label-notices-no-upnp-firewall = - you must manually configure your firewall to allow connections.
label-notices-no-upnp-portforward-a = - you must manually configure your router to allow and forward
label-notices-no-upnp-portforward-b = connections to your local IP and port.
label-notices-no-upnp-settings-a = - you can enable UPNPNATPMP (if supported by your router)
label-notices-no-upnp-settings-b = in the advanced tab of the settings menu.
label-notices-upnp-advertising = - game will be advertised to the local area network and internet.
label-notices-upnp-firewall = - you must manually configure your firewall to allow connections.
label-notices-upnp-portforward-a = - game will automatically configure port forwarding.
label-notices-upnp-settings-a = - you can disable UPNPNATPMP in the settings menu.
button-multiplayer-createserver-panel-change-map = change map
button-multiplayer-createserver-panel-create = create

## multiplayer-directconnect.yaml
label-directconnect-panel-title = connect to server
label-directconnect-panel-address = server address:
label-directconnect-panel-port = :
button-directconnect-panel-join = join

## playerprofile.yaml
button-profile-header-logout = logout
label-generate-keys-desc-a = connect to a forum account to identify
label-generate-keys-desc-b = yourself to other players, join private
label-generate-keys-desc-c = servers, and display badges.
button-generate-keys-key = connect to an openra forum account
label-generating-keys-desc-a = generating authentication key pair.
label-generating-keys-desc-b = this will take several seconds...
label-register-fingerprint-desc-a = an authentication key has been copied to your
label-register-fingerprint-desc-b = clipboard. add this to your user control panel
label-register-fingerprint-desc-c = on the openra forum then press continue.
label-checking-fingerprint-desc-a = querying account details from
label-checking-fingerprint-desc-b = the openra forum...
label-fingerprint-not-found-desc-a = your authentication key is not connected
label-fingerprint-not-found-desc-b = to an openra forum account.
label-connection-error-desc-a = failed to connect to the openra forum.
label-connection-error-desc-b = please check your internet connection.

## replaybrowser.yaml
label-replaybrowser-panel-title = replay viewer
label-filters-title = filter
label-filters-flt-gametype-desc = type:
dropdownbutton-filters-any = any
label-filters-flt-date-desc = date:
label-filters-flt-duration-desc = duration:
label-filters-flt-mapname-desc = map:
label-filters-flt-player-desc = player:
dropdownbutton-filters-flt-player = anyone
label-filters-flt-outcome-desc = outcome:
label-filters-flt-faction-desc = faction:
button-filters-flt-reset = reset filters
label-management-manage-title = manage
button-management-mng-rensel = rename
button-management-mng-delsel = delete
button-management-mng-delall = delete all
label-replay-list-container-replaybrowser-title = choose replay
button-replaybrowser-panel-watch = watch

## settings-advanced.yaml
label-network-section-header = advanced
checkbox-nat-discovery-container = enable UPNPNATPMP discovery
checkbox-fetch-news-container = fetch community news
checkbox-perfgraph-container = show performance graph
checkbox-check-version-container = check for updates
checkbox-perftext-container = show performance text
checkbox-sendsysinfo-container = send system information
label-sendsysinfo-checkbox-container-desc = your operating system, opengl and NET runtime versions, and language settings will be sent along with an anonymous ID to help prioritize future development.
label-debug-section-header = developer
label-debug-hidden-container-a = additional developer-specific options can be enabled via the
label-debug-hidden-container-b = debug.displaydevelopersettings setting or launch flag
checkbox-botdebug-container = show bot debug messages
checkbox-checkbotsync-container = check sync around botmodule code
checkbox-luadebug-container = show map debug messages
checkbox-checkunsynced-container = check sync around unsynced code
checkbox-replay-commands-container = enable debug commands in replays
checkbox-perflogging-container = enable tick performance logging

## settings-audio.yaml
label-audio-section-header = audio
label-no-audio-device-container = audio controls require an active sound device
checkbox-cash-ticks-container = cash ticks
checkbox-mute-sound-container = mute sound
label-sound-volume-container = sound volume:

checkbox-mute-background-music-container =
    .label = mute menu music
    .tooltip = mute background music when no specific track is playing

label-music-title-volume-container = music volume:
label-audio-device-container = audio device:
label-video-volume-container = video volume:
label-restart-required-container-audio-desc = device changes will be applied after the game is restarted

## settings-display.yaml
label-target-lines-dropdown-container = target lines:
label-status-bar-dropdown-container-bars = status bars:

checkbox-player-stance-colors-container =
    .label = player relationship colors
    .tooltip = change player colors based on relationship (own, enemy, ally, neutral)

checkbox-ui-feedback-container =
    .label = show UI feedback notifications
    .tooltip = show transient text notifications for UI events

checkbox-transients-container =
    .label = show game event notifications
    .tooltip = show transient text notifications for game events

checkbox-pause-shellmap-container = pause menu background
checkbox-hide-replay-chat-container = hide chat in replays
label-video-section-header = video
label-video-mode-dropdown-container = video mode:
dropdownbutton-video-mode-dropdown-container = windowed
label-window-resolution-container-size = window size:
label-window-resolution-container-x = x
label-display-selection-container = select display:
dropdownbutton-display-selection-container-dropdown = standard
checkbox-vsync-container = enable vsync
checkbox-frame-limit-gamespeed-container = limit framerate to game tick rate
label-gl-profile-dropdown-container = opengl profile:
label-restart-required-container-video-desc = display and opengl changes require restart

## settings-hotkeys.yaml
hotkey-group-game-commands = game commands
hotkey-group-viewport-commands = viewport commands
hotkey-group-observer-replay-commands = observer / replay commands
hotkey-group-unit-commands = unit commands
hotkey-group-unit-stance-commands = unit stance commands
hotkey-group-production-commands = production commands
hotkey-group-support-power-commands = support power commands
hotkey-group-music-commands = music commands
hotkey-group-chat-commands = chat commands
hotkey-group-control-groups = control groups
hotkey-group-editor-commands = editor commands
label-hotkeys-panel-filter-input = filter by name:
label-hotkeys-panel-context-dropdown = context:
label-hotkey-empty-list-message = no hotkeys match the filter criteria.
label-notices-readonly-notice = this hotkey cannot be modified
button-hotkey-remap-dialog-override = override

button-hotkey-remap-dialog-clear =
    .label = clear
    .tooltip = unbind the hotkey

button-hotkey-remap-dialog-reset =
    .label = reset
    .tooltip = reset to default

## settings-input.yaml
label-zoom-modifier-container = zoom modifier:
checkbox-alternate-scroll-container = alternate mouse panning
checkbox-lockmouse-container = lock mouse to window
label-mouse-scroll-type-container = pan behaviour:
label-scrollspeed-slider-container-scroll-speed = pan speed:
label-zoomspeed-slider-container-zoom-speed = zoom speed:
label-ui-scrollspeed-slider-container-scroll-speed = UI scroll speed:

## settings.yaml
button-settings-panel-reset = reset

## tooltips.yaml
label-latency-tooltip-prefix = latency:
label-anonymous-player-tooltip-name = anonymous player
label-bot-player-tooltip-name = bot
label-bot-managed-by-tooltip = bot managed by { $name }
label-game-admin = game admin

## gamesave-loading.yaml
label-gamesave-loading-screen-title = loading saved game
label-gamesave-loading-screen-desc = press escape to cancel loading and return to the main menu

hotkey-context =
    .player = player
    .spectator = spectator
    .chat-input = chat input
    .menu = menu
    .editor = editor

## chat.yaml
hotkey-description-openteamchat = open team chat
hotkey-description-opengeneralchat = open general chat
hotkey-description-togglechatmode = toggle chat mode
hotkey-description-autocomplete = autocomplete

## control-groups.yaml
hotkey-description-controlgroupselect01 = select group 
hotkey-description-controlgroupselect02 = select group 
hotkey-description-controlgroupselect03 = select group 
hotkey-description-controlgroupselect04 = select group 
hotkey-description-controlgroupselect05 = select group 
hotkey-description-controlgroupselect06 = select group 
hotkey-description-controlgroupselect07 = select group 
hotkey-description-controlgroupselect08 = select group 
hotkey-description-controlgroupselect09 = select group 
hotkey-description-controlgroupselect10 = select group 
hotkey-description-controlgroupcreate01 = create group 
hotkey-description-controlgroupcreate02 = create group 
hotkey-description-controlgroupcreate03 = create group 
hotkey-description-controlgroupcreate04 = create group 
hotkey-description-controlgroupcreate05 = create group 
hotkey-description-controlgroupcreate06 = create group 
hotkey-description-controlgroupcreate07 = create group 
hotkey-description-controlgroupcreate08 = create group 
hotkey-description-controlgroupcreate09 = create group 
hotkey-description-controlgroupcreate10 = create group 
hotkey-description-controlgroupaddto01 = add to group 
hotkey-description-controlgroupaddto02 = add to group 
hotkey-description-controlgroupaddto03 = add to group 
hotkey-description-controlgroupaddto04 = add to group 
hotkey-description-controlgroupaddto05 = add to group 
hotkey-description-controlgroupaddto06 = add to group 
hotkey-description-controlgroupaddto07 = add to group 
hotkey-description-controlgroupaddto08 = add to group 
hotkey-description-controlgroupaddto09 = add to group 
hotkey-description-controlgroupaddto10 = add to group 
hotkey-description-controlgroupcombinewith01 = combine with group 
hotkey-description-controlgroupcombinewith02 = combine with group 
hotkey-description-controlgroupcombinewith03 = combine with group 
hotkey-description-controlgroupcombinewith04 = combine with group 
hotkey-description-controlgroupcombinewith05 = combine with group 
hotkey-description-controlgroupcombinewith06 = combine with group 
hotkey-description-controlgroupcombinewith07 = combine with group 
hotkey-description-controlgroupcombinewith08 = combine with group 
hotkey-description-controlgroupcombinewith09 = combine with group 
hotkey-description-controlgroupcombinewith10 = combine with group 
hotkey-description-controlgroupjumpto01 = jump to group 
hotkey-description-controlgroupjumpto02 = jump to group 
hotkey-description-controlgroupjumpto03 = jump to group 
hotkey-description-controlgroupjumpto04 = jump to group 
hotkey-description-controlgroupjumpto05 = jump to group 
hotkey-description-controlgroupjumpto06 = jump to group 
hotkey-description-controlgroupjumpto07 = jump to group 
hotkey-description-controlgroupjumpto08 = jump to group 
hotkey-description-controlgroupjumpto09 = jump to group 
hotkey-description-controlgroupjumpto10 = jump to group 
hotkey-description-removefromcontrolgroup = remove from control group

## editor.yaml
hotkey-description-editorundo = undo
hotkey-description-editorredo = redo
hotkey-description-editorcopy = copy
hotkey-description-editorquicksave = save map
hotkey-description-editorpaste = paste
hotkey-description-editordeleteselection = delete selection
hotkey-description-editorselecttab = select tab
hotkey-description-editortilestab = tiles tab
hotkey-description-editoroverlaystab = overlays tab
hotkey-description-editoractorstab = actors tab
hotkey-description-editortoolstab = tools tab
hotkey-description-editorhistorytab = history tab
hotkey-description-editorsettingstab = settings tab
hotkey-description-editortogglegridoverlay = grid overlay
hotkey-description-editortogglebuildableoverlay = buildable terrain overlay
hotkey-description-editortogglemarkeroverlay = marker layer overlay

## game.yaml
hotkey-description-cyclebase = jump to base
hotkey-description-tolastevent = jump to last radar event
hotkey-description-toselection = jump to selection
hotkey-description-selectallunits = select all combat units
hotkey-description-selectunitsbytype = select units by type
hotkey-description-cycleharvesters = cycle harvesters
hotkey-description-pause = pause / unpause
hotkey-description-sell = sell mode
hotkey-description-repair = repair mode
hotkey-description-placebeacon = place beacon
hotkey-description-cyclestatusbars = cycle status bars display
hotkey-description-togglemute = toggle audio mute
hotkey-description-toggleplayerstancecolor = toggle player stance colors
hotkey-description-takescreenshot = take screenshot
hotkey-description-attackmove = attack move
hotkey-description-stop = stop
hotkey-description-scatter = scatter
hotkey-description-deploy = deploy
hotkey-description-guard = guard
hotkey-description-stanceattackanything = attack anything
hotkey-description-stancedefend = defend
hotkey-description-stancereturnfire = return fire
hotkey-description-stanceholdfire = hold fire
hotkey-description-stopmusic = stop
hotkey-description-pausemusic = pause or resume
hotkey-description-prevmusic = previous
hotkey-description-nextmusic = next

## observer.yaml
hotkey-description-observercombinedview = all players
hotkey-description-observerworldview = disable shroud
hotkey-description-replayspeedslow = slow speed
hotkey-description-replayspeedregular = regular speed
hotkey-description-replayspeedfast = fast speed
hotkey-description-replayspeedmax = maximum speed
hotkey-description-statisticsnone = disable statistics
hotkey-description-statisticsbasic = basic statistics
hotkey-description-statisticseconomy = economy statistics
hotkey-description-statisticsproduction = production statistics
hotkey-description-statisticssupportpowers = support power statistics
hotkey-description-statisticscombat = combat statistics
hotkey-description-statisticsarmy = army statistics
hotkey-description-statisticsgraph = statistics graph
hotkey-description-statisticsarmygraph = army value graph

## production-common.yaml
hotkey-description-cycleproductionbuildings = next facility
hotkey-description-selectproductionbuilding = current facility
hotkey-description-production01 = slot 
hotkey-description-production02 = slot 
hotkey-description-production03 = slot 
hotkey-description-production04 = slot 
hotkey-description-production05 = slot 
hotkey-description-production06 = slot 
hotkey-description-production07 = slot 
hotkey-description-production08 = slot 
hotkey-description-production09 = slot 
hotkey-description-production10 = slot 
hotkey-description-production11 = slot 
hotkey-description-production12 = slot 
hotkey-description-production13 = slot 
hotkey-description-production14 = slot 
hotkey-description-production15 = slot 
hotkey-description-production16 = slot 
hotkey-description-production17 = slot 
hotkey-description-production18 = slot 
hotkey-description-production19 = slot 
hotkey-description-production20 = slot 
hotkey-description-production21 = slot 
hotkey-description-production22 = slot 
hotkey-description-production23 = slot 
hotkey-description-production24 = slot 

## supportpowers.yaml
hotkey-description-supportpower01 = slot 
hotkey-description-supportpower02 = slot 
hotkey-description-supportpower03 = slot 
hotkey-description-supportpower04 = slot 
hotkey-description-supportpower05 = slot 
hotkey-description-supportpower06 = slot 

## viewport.yaml
hotkey-description-mapscrollup = scroll up
hotkey-description-mapscrolldown = scroll down
hotkey-description-mapscrollleft = scroll left
hotkey-description-mapscrollright = scroll right
hotkey-description-mapjumptotopedge = jump to top edge
hotkey-description-mapjumptobottomedge = jump to bottom edge
hotkey-description-mapjumptoleftedge = jump to left edge
hotkey-description-mapjumptorightedge = jump to right edge
hotkey-description-mapbookmarksave01 = record bookmark 
hotkey-description-mapbookmarkrestore01 = jump to bookmark 
hotkey-description-mapbookmarksave02 = record bookmark 
hotkey-description-mapbookmarkrestore02 = jump to bookmark 
hotkey-description-mapbookmarksave03 = record bookmark 
hotkey-description-mapbookmarkrestore03 = jump to bookmark 
hotkey-description-mapbookmarksave04 = record bookmark 
hotkey-description-mapbookmarkrestore04 = jump to bookmark 
hotkey-description-zoomin = zoom in
hotkey-description-zoomout = zoom out
hotkey-description-resetzoom = reset zoom

## Shroud
checkbox-fog-of-war =
    .label = fog of war
    .description = line of sight is required to view enemy forces

checkbox-explored-map =
    .label = explored map
    .description = initial map shroud is revealed

## DeveloperMode
checkbox-debug-menu =
    .label = debug menu
    .description = enables cheats and developer commands

## CrateSpawner
checkbox-crates =
    .label = crates
    .description = collect crates with units to receive random bonuses or penalties

## MapBuildRadius
checkbox-ally-build-radius =
    .label = build off allies
    .description = allows allies to place structures within your build area

checkbox-build-radius =
    .label = limit build area
    .description = limits structure placement to areas around construction yards

## MapOptions
checkbox-short-game =
    .label = short game
    .description = players are defeated when their bases are destroyed

dropdown-tech-level =
    .label = tech level
    .description = the units and abilities available to players

## MapOptions
dropdown-game-speed =
    .label = game speed
    .description = controls the rate at which time passes

## MapStartingLocations
checkbox-separate-team-spawns =
    .label = separate team spawns
    .description = players without assigned spawn points start as far as possible from enemy players

## SpawnStartingUnits
dropdown-starting-units =
    .label = starting units
    .description = the units players start with at the beginning of the game

## TimeLimitManager
dropdown-time-limit =
    .label = time limit
    .description = the player or team with the highest score at the end of this time wins

## Tooltip
label-tooltip-prefix =
    .ally = ally
    .enemy = enemy

