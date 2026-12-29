# LazyPig for the Forever client

Automatic loot rolls, quests, vendors, invitations and shortcuts. Open the window with the minimap button or `/lp`.

Based on https://github.com/hgrem4ke/octowow-addon-LazyPig-forever (commit 35fd8a3), itself a rewrite of
LazyPig 6 (https://github.com/obs1deus/obsideus_lazypig). Credits: Ogrisch, mrmr, Lexie, TrumpetX, Obsideus.
The original repository gives no licence, so do not redistribute this version without asking its author.

Checked in simulation only.

## 7.2.1
- Fast auto loot: takes everything as soon as the corpse opens and hides the loot window. The window shows when
  your bags are full, an item binds, or the group rolls for something. It needs the game's own Auto Loot, and
  leaves master loot alone. It works only for corpses opened with the interact key; the options are under Loot.

## 7.1.0, changes from 7.0.0
- Alt handles quests again, as in the 1.12 addon (7.0.0 used Shift). Ctrl+Alt and AltGr do not count.
- Selling grey items and repairing at every vendor are back as two separate options.
- Emerald Sanctum items and Wartorn scraps are recognised by item id, wherever they drop.
- "Alterac Valley: everything" covers every battleground, as before.
- A conversation the game already skips is no longer answered twice.
- Nothing is sold once the vendor's window is gone.
- Duels are requested by name; protected ("secret") chat and buff data is left alone.
- Mana buffs stay on in battlegrounds; the repeat filter is 30 seconds again and spares guild members and friends.
- Minimap button, flat dark window, delayed explanations that can be turned off, and a Help page.

## Not possible or not included
- Joining and queueing for battlegrounds, targeting the flag carrier, changing stance by itself.
- Auction house and open-mail shortcuts on Ctrl+Alt.
- Removing buffs by itself in combat: use the "Remove Salvation" key binding.
- Smart Salvation removal for shaman tanks.
- In raids a plain NPC sentence is never chosen by itself: it often starts a boss.
- Already done by the client: right-click into mail, trade and auction; splitting stacks; standing up.
