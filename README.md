# LazyPig for WoW Forever

Automatic loot rolls, quests, vendors, invitations and shortcuts. For the WoW Forever client (Interface 16001). Not tested on Blizzard's servers.

Some loot rules are for custom raids and items. They do nothing elsewhere.

## Where it comes from

| | |
|---|---|
| Fork of | https://github.com/hgrem4ke/octowow-addon-LazyPig-forever |
| Started from | commit [`35fd8a3e70`](https://github.com/hgrem4ke/octowow-addon-LazyPig-forever/commit/35fd8a3e707d49237567d4590ef0eba24ae732e6), version 7.0.0-octowow |
| Authors | Ogrisch, mrmr, Lexie, TrumpetX, Obsideus; Forever version by hgrem4ke. That one is a rewrite of https://github.com/obs1deus/obsideus_lazypig |
| Licence | none stated |

This isn't the authors' version but, at least for now, a quick fix of it. If you want to contribute, please consider
the original first: see [CONTRIBUTING.md](CONTRIBUTING.md). Problems with our changes belong here, not with the authors.

## What we changed

- Closer to the 1.12 version: Alt for quests again, selling grey items and repairing as separate options, and the old rules for battlegrounds and mana buffs.
- Fast auto loot with the interact key, without the loot window.
- Minimap button, a new window, and a Help page.
- The full list is in [CHANGELOG.md](CHANGELOG.md).

### Missing compared with the version it started from

- The French readme inside the addon folder.
- On by default no more: the Ctrl, Alt and Shift shortcuts, and Alt at a vendor. Turn them on in `/lp`. Settings you already have don't change.

[Every changed line](https://github.com/daev-code/LazyPig-Forever/compare/35fd8a3e70...main).

## Install

Download the repo and copy the `_LazyPig` folder inside it to `Interface\AddOns`. Replace the original version if you have it: both use the same folder and settings.

## Tests

Offline, against a simulated game. They need Python with `lupa` and nothing else.

    python -I tests/all.py

`tests/client_names.txt` lists the client's functions and events. Add a name there if a test says it's unknown but the
client has it.

---

The original readme:

# LazyPig — OctoWoW Forever

Automatic loot rolls, quests, vendors, invitations and shortcuts, with the OctoWoW raids and items. An adaptation of [Obsideus' LazyPig](https://github.com/obs1deus/obsideus_lazypig) 6.0.11.

Target client: OctoWoW Forever (interface 16001).

**Status:** checked in simulation only, not yet in game.

## How it works

The 1.12 addon replaces the game's own functions. The modern client has none of them, and replacing the new ones would break protected buttons in combat, so the code was rewritten on the modern functions. Nothing of the game's interface is replaced.

### Loot rolls
Choose Need, Greed, Pass or "By hand" for each category in `/lp`. At first only Corrupted Sand and Necrotic Runes are rolled (Need); everything else waits for your choice, because a roll cannot be taken back.

- Classic raids: Zul'Gurub, Molten Core, Blackwing Lair, Ahn'Qiraj, Naxxramas, and Alterac Valley.
- OctoWoW: Corrupted Sand (Black Morass), Arcane Essence and Overcharged Ley Energy (Karazhan), Dreamscale and dream fragments (Emerald Sanctum).
- Your own items: drag them into the window, or use the commands below. They come before the other rules.

### Shortcuts

| Keys | Action |
| --- | --- |
| Ctrl+Alt | Roll on green items, confirm a window, accept or start a trade, send the mail |
| Ctrl+Shift | Follow the target |
| Alt+Shift | Inspect the target |
| Ctrl+Alt+Shift (0.8 s) | Logout |
| Alt at a vendor | Sell grey items and repair |
| Shift at an NPC | Take and hand in quests, repeat the one you clicked |

AltGr counts as Ctrl+Alt. Nothing happens while you are typing.

### Also
Invitations, summons, resurrections, duels, battleground release and exit, skipping useless conversations, dismounting, removing Salvation and mana buffs, chat filters.

## Commands

- `/lp` or `/lazypig`: options.
- `/lp need <item>`, `/lp greed <item>`, `/lp pass <item>`, `/lp remove <item>`: your own items.

## Differences from the 1.12 version

- Already done by the client: right-clicking an item into the mail, a trade or the auction house, and splitting stacks.
- Not included, because the client reserves them for a real click or probably does: joining and entering battlegrounds, posting and buying at the auction house, targeting the flag carrier.
- Buffs are removed automatically only out of combat. In combat, use the "Remove Salvation" key binding.
- In raids, plain NPC sentences are never chosen automatically: they often start a boss.

## Installation

1. On GitHub, use **Code → Download ZIP** and unzip it.
2. Copy `_LazyPig` into `_forever_\Interface\AddOns` inside your game folder.
3. Restart the game completely (a `/reload` is not enough for new files).

See also `_LazyPig/LISEZMOI.md` (French).

## Credits

Ogrisch, mrmr, Lexie, TrumpetX and Obsideus for LazyPig.

## Licence

The original repository gives no licence. Ask its author before distributing this version.

See [CHANGELOG.md](CHANGELOG.md) for the history of this repository.
