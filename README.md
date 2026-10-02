# TurtleChatColors

Based on [DaMaGepyHUN/TurtleChatColors](https://github.com/DaMaGepyHUN/TurtleChatColors).

## What this addon does

- **Clickable, class-colored names in system messages.** Death and level-up messages normally show plain-text names. This makes those names clickable (whisper-ready) and colors them by class if the player is in your guild; otherwise silver or green.
- **Compacts death/level-up messages into one line**, with a number of asterisks scaled to the player's level (one `*` per 10 levels) to show significance at a glance.
- **Highlights keywords in chat** — things like WTS, LF2M, dungeon names (Stockades, Dire Maul, Deadmines, UBRS, GC), and role callouts like "Healer" or "2dps" — in Trade, General, and World/LFG channels.
- **Guild death/level-up auto-announce**, with a secret switch so the addon doesn't spam the announcement for people who don't have it installed — they can still see it posted normally.
- **`/gs <text>`** — searches the guild roster by name or officer/public note (e.g. `/gs alch` to find alchemists).
- **`/run showrested()`** — prints current rested-XP bonus percentage.
- **`/run deletetorches()`** — one-click deletes all "Dim Torch" items from your bags.

## What changed vs. the original

Two correctness/performance fixes, both confined to `TurtleChatColors.lua`:

### 1. Name/level cache was scanned linearly instead of indexed directly

`TurtleChatColors_Names` and `TurtleChatColors_Level` are saved as proper name-keyed tables (`TurtleChatColors_Names[name] = color`), but were *read* by looping over every entry and comparing names one by one:
```lua
for name, color in TurtleChatColors_Names do
  if name == arg2 then ... end
end
```
This ran on every chat message the addon processes, and got slower the longer you played as more names accumulated in the cache. Changed to a direct table lookup: `TurtleChatColors_Names[arg2]`.

**Effect:** O(names seen this session) → O(1), on every processed message, for the life of the session.

### 2. Guild roster was scanned 2–3× per message for the same name

`GetGuildMemberInfo()` does a full scan over every guild member. Six message-handling blocks (PvE death, PvP death, environmental death, level-up, the "Immortal" message, the "Inferno Challenge" message) each called it once to get the player's info, then called it **again** a few lines later just to re-check guild membership for the exact same name — with nothing having changed in between. Now each block scans once, caches the result, and reuses it.

**Effect:** cuts guild-roster scans per message from 2–3 down to 1 (2 only on the rare retry path). On a server with frequent death messages and a large guild roster, this was the single most expensive repeated operation in the addon, and almost all of it was pure duplication.

### Bonus: a real bug fixed along the way

One of the six blocks had:
```lua
level,hClass,hZone,hNote_,oNote = GetGuildMemberInfo(hName)
```
— `hNote_` instead of `hNote`, missing a placeholder for the `online` return value. `GetGuildMemberInfo` returns six values (`level, class, zone, note, online, onote`), so this line silently put the player's **online status** into `oNote` — the variable actually displayed as the officer note — whenever the retry branch wasn't hit. This is very likely why a third redundant call existed at all: an undocumented workaround that re-fetched the values correctly afterward. Fixed the argument list directly, which made that workaround call unnecessary, so it was removed instead of patched around.

**Effect:** the "reached level X in Hardcore" message's officer-note display now actually shows the officer note instead of an online/offline flag, for anyone found on the first lookup (the common case).

## Verification

- Simulated the guild-roster caching against a mock roster across "found immediately," "found via retry," and "not found" cases — identical results to the original in every case, with half the scan count.
- Reapplying the change to a clean copy of the original file reproduces the shipped file exactly, byte for byte.
- Not tested in a live client — verification above is static/simulated only.

## Files changed

```
TurtleChatColors.lua   (TurtleChatColors_ClassData, and 6 message-handling blocks)
```
