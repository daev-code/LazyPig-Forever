--# converted settings: sand passed, bijou greeded, nothing else rolled
eq(called("SetCVar lootUnderMouse 1"), 1) eq(SV.LPCONFIG.importCVars, nil)
rolls = {{id=50203,name="Corrupted Sand"},{id=19707,name="Red Hakkari Bijou"},{id=22484,name="Necrotic Rune"},{id=17010,name="Fiery Core"},{id=20381,name="Dreamscale"},{id=1,name="Green Sword"},{id=19698,name="Zulian Coin",greed=false}}
for i = 1, 7 do fire("START_LOOT_ROLL", i, 60) end
eq(called("^RollOnLoot 1 0$"), 1, "sand") eq(called("^RollOnLoot 2 2$"), 1, "bijou") eq(called("^RollOnLoot 3 1$"), 1, "rune") eq(called("^RollOnLoot"), 3, "others")
fire("CONFIRM_LOOT_ROLL", 3, 1, "") fire("CONFIRM_LOOT_ROLL", 6, 1, "") eq(called("^ConfirmLootRoll"), 1, "confirm only own rolls") eq(#out, 1, "quiet")
state.zone = {"Alterac Valley","pvp",0,"",40,0,false,30} fire("START_LOOT_ROLL", 6, 60) eq(called("^RollOnLoot 6 1$"), 1, "AV")
--# converted settings: invitations, summons, duels, vendor and keys do nothing
fire("PARTY_INVITE_REQUEST", "X", false, false, false, true, false, false, "guildie", false) fire("CONFIRM_SUMMON", 0, false) fire("DUEL_REQUESTED", "X")
bags[1] = {quality=0, hyperlink="x", stackCount=1} state.cost = 50 state.mods = "A" API.MerchantFrame.shown = true fire("MERCHANT_SHOW") fire("MODIFIER_STATE_CHANGED", "LALT", 1) wait(2)
state.mods = "CA" wait(2) state.mods = "CAS" wait(2) eq(#calls, 1, "calls (only the CVar)")
--# resurrection in an instance
state.zone = {"Dire Maul","party",0,"",5,0,false,429} state.healerCombat = true fire("RESURRECT_REQUEST", "Healer") eq(called("^AcceptRes"), 0)
state.healerCombat = false fire("RESURRECT_REQUEST", "Healer") eq(called("^AcceptRes"), 1)
state.zone = {"World","none"} fire("RESURRECT_REQUEST", "Healer") eq(called("^AcceptRes"), 1)
--# smart Salvation
state.buffs = {{name="Blessing of Might"},{name="Greater Blessing of Salvation"}} fire("UNIT_AURA", "player", {}) wait(1) eq(called("CancelUnitBuff"), 0, "not tanking")
state.buffs[3] = {name="Righteous Fury"} state.combat = true fire("UNIT_AURA", SECRET, {}) wait(1) eq(called("CancelUnitBuff"), 0, "combat")
state.combat = false fire("PLAYER_REGEN_ENABLED") wait(1) eq(called("CancelUnitBuff player 2 HELPFUL"), 1)
state.buffs = {{name=SECRET}, SECRET} fire("UNIT_AURA", "player", {}) wait(1)
--# gossip
local function show(...) calls = {} state.gossip = {...} fire("GOSSIP_SHOW") return called("SelectOption") end
local taxi, talk, bind = {name="Fly", icon=132057, orderIndex=3}, {name="Hello", icon=132053, orderIndex=0}, {name="Inn", icon=132052, orderIndex=1}
state.mounted = true eq(show(taxi), 1) eq(called("^SelectOption 3"), 1) eq(called("Dismount"), 1) eq(show(taxi, talk), 0) eq(show(bind, talk), 0, "binder")
eq(show({name="Fly", icon=132057, orderIndex=0, selectOptionWhenOnlyOption=true}), 0, "game does it") state.mods = "S" eq(show(talk), 0) state.mods = ""
state.zone = {"MC","raid",0,"",40,0,false,409} eq(show(talk), 0, "raid")
--# quests with Alt, not AltGr or Shift
state.avail = {{questID=9}} state.gossip = {}
for _, m in ipairs({"", "S", "CA"}) do state.mods = m fire("GOSSIP_SHOW") fire("QUEST_DETAIL") fire("QUEST_PROGRESS") fire("QUEST_COMPLETE") end eq(#calls, 1)
state.mods = "A" fire("GOSSIP_SHOW") eq(called("GossipAvailable 9"), 1) fire("QUEST_DETAIL") eq(called("^AcceptQuest"), 1) fire("QUEST_PROGRESS") eq(called("^CompleteQuest"), 1)
state.choices = 3 fire("QUEST_COMPLETE") eq(called("GetQuestReward"), 0, "choice left to the player") state.choices = 0 fire("QUEST_COMPLETE") eq(called("GetQuestReward 0"), 1)
--# dismount
state.mounted = true fire("UI_ERROR_MESSAGE", 1, SECRET) fire("UI_ERROR_MESSAGE", 1, "Out of range") eq(called("Dismount"), 0) fire("UI_ERROR_MESSAGE", 1, "ERR_ATTACK_MOUNTED") eq(called("Dismount"), 1)
--# vendor options
SV.LPCONFIG.AUTOSELL, SV.LPCONFIG.AUTOREPAIR = true, true state.cost = 50 API.MerchantFrame.shown = true
bags[2] = {quality=0, hyperlink="x", stackCount=2} bags[3] = {quality=2, hyperlink="y"} bags[4] = {quality=0, hyperlink="z", hasNoValue=true} bags[5] = {quality=0, hyperlink="x"}
fire("MERCHANT_SHOW") wait(.3) API.MerchantFrame.shown = false wait(2) eq(called("UseContainerItem"), 1, "stops with the window") eq(called("RepairAll"), 0)
API.MerchantFrame.shown = true fire("MERCHANT_SHOW") wait(2) eq(called("UseContainerItem 0 [25]"), 2) eq(called("UseContainerItem"), 2) eq(called("RepairAll"), 1)
--# fast auto loot only with the interact key
local part = {GetAlpha = function(s) return s.a or 1 end, SetAlpha = function(s, a) s.a = a end}
API.LootFrame.GetChildren = function() return part end API.LootFrame.GetRegions = function() end
local key = function() API.C_PlayerInteractionManager.InteractUnit("anyinteract") end
local function open() calls = {} loot = {{name="Cloth"}} fire("LOOT_READY", true) return called("^LootSlot") end
eq(SV.LPCONFIG.FASTLOOTKEY, true) eq(open(), 0, "clicked") eq(part.a, nil) fire("LOOT_CLOSED")
key() wait(.5) eq(open(), 1, "key") eq(part.a, 0) fire("LOOT_CLOSED") wait(1) eq(open(), 0, "a click after the key") fire("LOOT_CLOSED")
key() wait(3) eq(open(), 0, "key long ago")
--# fast auto loot
SV.LPCONFIG.FASTLOOTKEY = false
local part = {a = .8, GetAlpha = function(s) return s.a end, SetAlpha = function(s, a) s.a = a end}
API.LootFrame.GetChildren = function() return part end API.LootFrame.GetRegions = function() end
local function open(...) calls = {} loot = {...} fire("LOOT_READY", true) return called("^LootSlot") end
eq(open({name="Cloth"}, {name="Coin"}), 2) eq(part.a, 0, "window hidden") fire("LOOT_READY", true) eq(called("^LootSlot"), 2, "once") fire("LOOT_CLOSED") eq(part.a, 0, "still fading") wait(.4) eq(part.a, .8, "normal again")
-- the next corpse at once
open({name="Cloth"}) fire("LOOT_CLOSED") eq(open({name="Coin"}), 1) wait(.4) eq(part.a, 0, "next one stays hidden") wait(.4) eq(part.a, .8, "left over: shown")
fire("LOOT_CLOSED") open({name="Cloth"}) fire("UI_ERROR_MESSAGE", 1, SECRET) eq(part.a, 0) fire("UI_ERROR_MESSAGE", 1, "Inventory is full.") eq(part.a, .8, "bags full") fire("LOOT_CLOSED") wait(1)
open({name="Boots"}) fire("LOOT_BIND_CONFIRM", 1) eq(part.a, .8, "binds") fire("LOOT_CLOSED") wait(1)
eq(open({name="Epic", locked=true}, {name="Coin"}), 1, "not the rolled one") eq(called("^LootSlot 2"), 1) eq(part.a, .8) fire("LOOT_CLOSED") wait(1)
calls = {} fire("LOOT_READY", false) eq(called("^LootSlot"), 0, "by hand") eq(open(), 0, "empty")
state.method = 2 eq(open({name="Coin"}), 0, "master loot") state.method = 1 eq(open({name="Coin"}), 1, "group loot") fire("LOOT_CLOSED") wait(1)
SV.LPCONFIG.FASTLOOT = false eq(open({name="Coin"}), 0, "off")
--# window, options, help, tooltip
API.LazyPigMinimapButton:Click() eq(API.LazyPigOptionsFrame.shown, true) eq(option("Accept invitations: guild").checked, false) eq(option("Salvation: when tanking").checked, true)
option("Repair at every vendor").checked = false option("Repair at every vendor"):Click() eq(SV.LPCONFIG.AUTOREPAIR, true)
for _, f in ipairs(frames) do if f.text == "Help" then f:Click() end end
local b = option("Decline duels") b.scripts.OnEnter(b) wait(.6) eq(API.GameTooltip.text:find("Decline duels") ~= nil, true) b.scripts.OnLeave(b)
API.SlashCmdList.LAZYPIG("need Some Thing") eq(SV.LPCONFIG.custom["some thing"].choice, 1)
--# chat filters
local hide = function(e, text, guid) for _, f in ipairs(filters) do if f[1] == e and f[2](nil, e, text, "P", "", "", "", "", 0, 1, "World", 0, 5, guid) then return true end end return false end
eq(hide("CHAT_MSG_SAY", "#showtooltip Judgement", "x"), true) eq(hide("CHAT_MSG_CHANNEL", "hi", "x"), false) eq(hide("CHAT_MSG_CHANNEL", SECRET, SECRET), false) eq(hide("CHAT_MSG_LOOT", SECRET), false)
SV.LPCONFIG.WORLDALWAYS = true eq(hide("CHAT_MSG_CHANNEL", "hi", "x"), true) eq(hide("CHAT_MSG_LOOT", "Bob receives loot"), false)
--# defaults without settings @nosv
eq(SV.LPCONFIG.SPECIALKEY, false) eq(SV.LPCONFIG.AUTOSELL, false) eq(called("SetCVar"), 0)
