# TurtleChatColors (Patched for WoW 1.12 / Turtle WoW)

> Improved guild chat and system messages: clickable class-colored names, compact Hardcore death/level-up formatting, keyword highlighting, and guild roster search.

## Client Mods Used
| Mod | Purpose in this addon | Required? |
|---|---|---|
| ClassicAPI | Optional `C_PlayerCache.GetPlayerInfoByName`, `GetCurrentChatGUID` + `GetPlayerInfoByGUID`, `NAME_PLATE_UNIT_ADDED`, `PLAYER_FOCUS_CHANGED` passive class-learning, `C_ClassColor.GetClassColor` custom class color sync, `/tcc classnames` (`SetChatColorNameByClass`), and AddOn Options panel (`InterfaceOptions_AddCategory`) | Optional |

*(The addon runs in pure Vanilla 1.12 Lua 5.0 mode when ClassicAPI is absent.)*

## Features
- **Clickable, class-colored names in system messages:** Hardcore death, level-up, Immortal, and Inferno Challenge messages become compact, clickable (`|Hplayer:...`), and class-colored for guild members as well as non-guild players seen in target/mouseover/party/raid (or `C_PlayerCache`).
- **Chat keyword highlighting:** Highlights LFG/LFM, WTS/WTB/WTT, dungeon/zone abbreviations (including Turtle WoW 1.17.2/1.18.x zones & world bosses), roles, and class names in World, Trade, General, LookingForGroup, Hardcore, and Guild channels while preserving item/player hyperlinks.
- **Guild chat `[Name]` / `@Name` coloring:** Class-colors bracketed or `@`-mentioned player names at the start of guild messages.
- **Guild search (`/gs <text>` / `/gsearch <text>`):** Searches guild member names, public notes, and officer notes (case-insensitive) and prints clickable player links.
- **Saved settings & slash toggles (`/tcc`):** Persists lightweight boolean toggles (`TurtleChatColorsDB`) for keyword highlighting, HC formatting, `RIP :(` suffix, and AH sold sound.

## What Was Fixed / Improved
- **Fixed Lua 5.0 `string.gmatch` crash on load:** Replaced all 8 `string.gmatch` calls with Lua 5.0 `string.gfind`.
- **Fixed `/gs` (`GShowGNInfo`) never displaying results:** Fixed `if level then` to `if hLevel then`, added `nil` guards on `nnote`/`onote` in `searchguild()`, switched to plain `string.find(..., 1, true)`, guarded `hClass`/`hZone` against `nil`, and removed the original author's personal hardcoded alt lists.
- **Fixed Hardcore system message crashes & officer-note bugs:**
  - Fixed `hNote_,oNote` typo in PvP and natural/burn/drown death blocks via `TCC_LookupGuildie`.
  - Guarded `strsub` and `string.find(...) > 15` against `nil` / `"??"` offsets, and moved `hLevel == 60` check after `hLevel` is parsed.
- **Fixed `/who` results being hidden:** Removed unconditional suppression of `"player ... total"` and `"[...] Level ... - ..."` system messages.
- **Fixed `TCCHighlightStrs` hyperlink/texture corruption & leading-separator word loss:** Protected hyperlinks (`|H...|h`), inline textures (`|T...|t`), and atlases (`|A...|a`) before phrase replacement/word splitting, fixed the leading-separator off-by-one bug, and replaced ~450 per-word linear scans with O(1) hash lookups.
- **Added session-only non-guild class learning (cross-faction safe, 0B SavedVariables):** Learns `englishClass` from `target`, `mouseover`, `party1..4`, `raid1..40`, plus optional `ClassicAPI` `C_PlayerCache`.
- **Added `TurtleChatColorsDB` toggles & synced version (`1.7`):** Added `/tcc highlight`, `/tcc hc`, `/tcc rip`, `/tcc ahsound`, `/tcc status`, `/tcc dt`, `/tcc rested`, and `/tcc gs <text>`.

## Usage
- `/gs <text>` (or `/gsearch`, `/searchguild`, `/guildsearch`, `/gsrc`, `/gsrch`, `/searchg`) — Search guild members and notes.
- `/tcc options` (or `/tcc config`) — Open the AddOn Options panel (ClassicAPI v1.27+).
- `/tcc highlight` — Toggle keyword highlighting.
- `/tcc hc` — Toggle HC death/level-up formatting.
- `/tcc rip` — Toggle `RIP :(` suffix on HC deaths.
- `/tcc ahsound` — Toggle sound on AH sale.
- `/tcc classnames` — Toggle sender class colors on chat prefixes (ClassicAPI, off by default).
- `/tcc status` — Show current settings and `C_PlayerCache` status.
- `/tcc dt` — Delete all `Dim Torch` items from bags.
- `/tcc rested` — Show current rested XP percentage.
- `/tcc gs <text>` — Same as `/gs <text>`.

## Credits & License
- Original addon: [DaMaGepyHUN/TurtleChatColors](https://github.com/DaMaGepyHUN/TurtleChatColors)
- License: Same as original addon.
