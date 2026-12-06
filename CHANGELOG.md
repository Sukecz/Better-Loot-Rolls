# Changelog

All notable changes to Better Loot Rolls will be documented in this file.

## [Unreleased]

## [0.2.1] - 2026-12-06

### Added

- Optional Escape key dismissal for the main roll window.
- First-name-only display on WoW Forever in winner summaries, expanded player
  rows, and hover details, enabled by default with an option to show surnames.

## [0.2.0] - 2026-11-09

### Added

- WoW Forever support alongside Classic Era/Hardcore and TBC Classic.
- Compact hover details for all players, with Need-first ordering, roll values,
  winner markers, and an indicator for your own player.
- The winner's choice beside their result and a separate, clearly labeled
  tooltip for your own choice icon. Hover the item icon for its full tooltip.

### Release

- Stable release of the functionality from 0.2.0-beta.2, with no runtime changes.
- Automated tests and package checks pass; maintainer in-game verification of
  Forever remains pending.

## [0.2.0-beta.2] - 2026-11-09

### Added

- Compact roll preview on hover: player names, choices, rolls, winner, and your
  own player marker. Hover the item icon to see the full item tooltip.
- Need-first ordering in both the hover preview and expanded details, with
  higher rolls first within each choice and confirmed winners first on ties.
- Winner choice icon beside the result, separate from the existing own-choice
  icon, which now has an explicit “Your roll” tooltip.

## [0.2.0-beta.1] - 2026-10-05

### Added

- Experimental WoW Forever beta support with a dedicated Camelot TOC and
  encounter-based loot history adapter.
- Forever Need main/off spec, Transmog, Greed, Pass, waiting, roll values, and
  winner display in the shared roll window.
- Client-specific loot events and API backend information in `/blr api`.
- Offline regression coverage for Forever rolls and the Era/TBC paths.

### Fixed

- Check the full bounded history for duplicates when the client replays more
  than five completed rolls after login or `/reload`.

Forever support still requires in-game group-loot and persistence testing.

## [0.1.7] - 2026-08-24

### Fixed

- Load missing item data after login and refresh saved history icons as soon as
  the item cache becomes available.

## [0.1.6] - 2026-08-22

### Fixed

- Restore the main roll window after `/reload` when it was previously open.
- Keep completed-roll history separate for each character instead of sharing
  it account-wide.

## [0.1.5] - 2026-08-11

### Fixed

- Use a dedicated 256px TGA icon in the in-game AddOns list.

## [0.1.4] - 2026-08-08

### Fixed

- Keep the main roll window on the standard UI layer so inventory and other
  regular Blizzard windows can appear above it.

## [0.1.3] - 2026-08-03

### Changed

- Reduced the minimum roll-window width to 140 pixels. Below 180 pixels, only
  item names are hidden; roll results, choice icons, and player details remain.
- Replace the addon-specific Windows deployer with one shared launcher that
  validates and updates Better Loot Rolls, Simple Scrolling Loot, and Simple
  Arsenal Swap in a single run.
- Close the Windows deployment window automatically on success and keep it open
  when an error needs to be read.

## [0.1.2] - 2026-07-31

### Added

- Added a small one-click clear-history icon beside the settings gear in the
  main roll window. It clears completed history without a confirmation prompt.

## [0.1.1] - 2026-07-29

### Changed

- Reduced the minimum window width to 180 pixels and made item headers use
  their available space dynamically instead of leaving a fixed center gap.

## [0.1.0] - 2026-07-29

### Changed

- Reworked the main roll window into a compact modern panel with a minimal
  header and denser item and player rows.
- Added a subtle Better Loot Rolls label to the existing compact title bar.
- Reduced the minimum window width and tightened the player, choice, and
  three-digit roll columns for narrow layouts.
- Removed nested item-card borders and replaced the standard Blizzard scrollbar
  with a minimal right-side scroll indicator.
- Corrected the scrollbar direction and enlarged its thumb and clickable area
  for easier dragging.
- Loot entries now start collapsed and can be expanded individually to show
  player choices and roll details.
- Collapsed entries now summarize roll progress, the winning player and roll,
  or an all-passed result.
- Item headers now show the player's own Need, Greed, Disenchant, or Pass icon
  even while the entry is collapsed.
- Expanded entries remain open when an active roll becomes completed.
- Added configurable window opacity with a live preview in the options panel.
- Reorganized options into clear history and appearance sections with visible
  scale and opacity values.
- Made the options window movable by dragging its header.
- Added a concise login message pointing users to `/blr options`.

## [0.1.0-alpha.2] - 2026-07-28

### Added

- Shared Classic Era/Hardcore and TBC Classic Anniversary support.
- CurseForge project metadata for automated alpha publication.

## [0.1.0-alpha.1] - 2026-07-28

### Added

- Initial Classic Era addon project structure.
- Movable and fully resizable recent-roll window.
- Live Need, Greed, Disenchant, Pass, roll value, and winner display.
- Account-wide bounded history with a configurable 5–100 item limit.
- Options for automatic opening, history size, and window scale.
- `/blr` commands for display, configuration, clearing, reset, and diagnostics.
- Lua 5.1 syntax, TOC, database, and roll-tracker tests.
- Better Loot Rolls artwork in the addon list and window title.
