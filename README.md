# Better Loot Rolls

Better Loot Rolls is a lightweight group-loot history window for World of
Warcraft Classic Era, Classic Hardcore, TBC Classic Anniversary, and WoW Forever. It
presents the same server-provided roll information as Blizzard's `/loot`
window in a movable, fully resizable view.

The included Better Loot Rolls artwork is used in the WoW addon list and in the
addon metadata. The in-game roll window uses a compact header to keep the focus
on loot information.

![Better Loot Rolls in game](assets/screenshot.png)

For each recent item it shows:

- the item icon and link with roll progress or the final result in a collapsed
  summary;
- the player's own Need, Greed, Disenchant, or Pass icon in every item header;
- expandable details for every participating player with class color;
- Need, Greed, Disenchant, Pass, or waiting state;
- each completed roll value;
- a clear winner marker.

The default history contains the last 20 completed items and can be set from 5
to 100. Active rolls are always shown above completed history. Better Loot
Rolls is deliberately not a long-term loot archive and does not collect
statistics.

The addon only observes `C_LootHistory`. It does not alter Blizzard's `/loot`
window and never automates a loot choice.

## Installation

Copy the addon as `BetterLootRolls` into the matching client:

```text
World of Warcraft/_classic_era_/Interface/AddOns/BetterLootRolls/
World of Warcraft/_classic_/Interface/AddOns/BetterLootRolls/
World of Warcraft/_forever_/Interface/AddOns/BetterLootRolls/
```

After logging in, use `/blr` to toggle the window.
A concise chat message points to `/blr options` on each login.

Under `/blr options`, enable **Close window with Escape** to dismiss the roll
window with Esc. On WoW Forever, **First names only** is on by default for
winner summaries, expanded player rows, and hover details. Turn it off to show
surnames. Click **Apply** to save your choices.

## Commands

- `/blr` — toggle the roll window;
- `/blr options` — open options;
- `/blr history 20` — keep the chosen number of completed rolls (5–100);
- `/blr clear` — clear completed history;
- `/blr reset` — reset window position, size, and scale;
- `/blr api` — print a compact client/API compatibility report.

The main window can be moved by dragging its subtle title bar and resized from
its bottom-right corner. Below 180 pixels wide, item names are hidden to make
room while the item icon, roll result, own-choice icon, and expandable player
details remain available. The window uses the standard UI layer, allowing
inventory and other regular Blizzard windows to appear above it. Hovering a row
shows each player’s choice and roll, with Need first and higher rolls first
within each choice. A check marks the winner and “(You)” identifies your own
row. The icon
beside the winner’s name shows their choice; the separate rightmost icon always
shows your own choice, with a “Your roll” tooltip. Hover the item icon for the
full item tooltip. Expanded details
use the same ordering. Its small red X
beside the settings gear immediately clears completed history; active rolls are
left intact. The options window can also be moved by dragging its header. Click
an item row to expand or collapse its roll details; Shift-click still inserts
the item link into chat. Position, size, scale, and history limit are stored
account-wide, while completed-roll history is kept separately for each
character. Whether the main window is open also survives `/reload`. An
expanded active roll stays open when its winner is announced.

## Current verification status

The source targets Classic Era interface `11509` and TBC interface `20506`,
using the shared `C_LootHistory` API shapes present in Era 1.15.9 and TBC
2.5.6. Offline Lua 5.1 and model tests are included; live-client behavior is
not covered by the automated test suite.

Forever uses interface `16001`, game type `camelot`, and the encounter-based
`C_LootHistory` API. Its Need (main spec/off spec), Transmog, Greed, Pass, waiting,
roll values, and winners are normalized into the same window. Only choices
reported by the client are displayed; no Disenchant choice is invented for
Forever's API. Maintainer in-game verification of Forever support is still pending.
Before treating it as verified, test active rolls, winners, everyone passing,
automatic opening, and saved settings/history after `/reload` and relogging.

## Support

Source code and issue tracking:

https://github.com/Sukecz/Better-Loot-Rolls

## Development

Run the local checks with:

```bash
bash tests/run.sh
```

### Windows deployment

The shared deployment tool is maintained in the separate local
`/home/msminipc/projects/wow-addon-deployer` repository. Run it through
`/home/msminipc/bin/deploy-wow-addons-pc` on MINIPC. It tests and validates the
registered addons before synchronizing their runtime files and does not touch
WoW SavedVariables. Do not restore a private deploy-script copy in this addon
repository; client targets and compatibility flags are maintained centrally.
