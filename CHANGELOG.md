# Changelog

## 2026-12-29 — 7.2.1

### Added
- Fast auto loot: everything is taken as soon as the corpse opens, without the loot window. The window shows when your bags are full, an item binds, or the group rolls for something. It needs the game's own Auto Loot, and leaves master loot alone.
- It works only for corpses opened with the interact key, unless you change that under Loot.

### Changed
- The minimap button shows its tooltip at once.

## 2026-12-29 — 7.1.0

### Added
- Selling grey items and repairing at every vendor, as two separate options.
- Minimap button, a new window, explanations that can be turned off, and a Help page.

### Changed
- Alt handles quests again, as in the 1.12 addon (7.0.0 used Shift). Ctrl+Alt and AltGr don't count.
- Emerald Sanctum items and Wartorn scraps are recognised by item ID, wherever they drop.
- "Alterac Valley: everything" covers every battleground, as before.
- Mana buffs stay on in battlegrounds. The repeat filter is 30 seconds again and spares guild members and friends.

### Removed
- The French readme inside the addon folder.
- On by default no more: the Ctrl, Alt and Shift shortcuts, and Alt at a vendor. Turn them on in `/lp`. Settings you already have don't change.

### Fixed
- A conversation the game already skips is no longer answered twice.
- Nothing is sold once the vendor's window is gone.
- Duels are requested by name, and hidden chat and buff data is left alone.

## 2026-12-26 — 7.0.0, first version for OctoWoW Forever

### Added
- Rewrite of LazyPig 6.0.11 for the modern client.
- OctoWoW items: Corrupted Sand, Arcane Essence, Overcharged Ley Energy, Emerald Sanctum fragments.
- A list of your own items, with a choice for each.
- Key bindings to remove Salvation and drop the flag in combat.

### Changed
- Categories use exact item names where a word such as "Coin" or "Idol" would also catch OctoWoW items.
- Automatic rolls start on "By hand", except Corrupted Sand and Necrotic Runes.
- Ctrl+Alt confirms only a list of harmless windows, never a deletion.

### Checked
- 69 simulated checks. Not yet tried in game.
