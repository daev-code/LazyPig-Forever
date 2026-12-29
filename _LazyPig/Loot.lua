-- Fast auto loot: takes everything as soon as the corpse opens, instead of one item at a time, and keeps the
-- loot window out of sight. The window shows itself when something can't be taken.
local _, ns = ...
local LP = ns.LP

local WAIT = 0.5 -- what is still there after this long needs the player
local veiled = {} -- parts of the loot window -> how visible they were
local current -- the corpse that is open now; a new table for each

-- The window fades in and out by itself, which would undo hiding the window as a whole: its parts are hidden.
local function Veil()
	for _, list in ipairs({{LootFrame:GetChildren()}, {LootFrame:GetRegions()}}) do
		for _, part in ipairs(list) do
			if veiled[part] == nil then
				veiled[part] = part:GetAlpha()
				part:SetAlpha(0)
			end
		end
	end
end
local function Unveil()
	for part, alpha in pairs(veiled) do part:SetAlpha(alpha) end
	veiled = {}
end

-- The game's keys Interact With Target and Interact With Mouseover both end up here; a click doesn't.
local KEY_TIME = 1.5 -- the corpse opens a moment after the key
local pressed
hooksecurefunc(C_PlayerInteractionManager, "InteractUnit", function() pressed = GetTime() end)
local function ByKey() return pressed ~= nil and GetTime() - pressed <= KEY_TIME end

local function MasterLoot()
	return IsInGroup() and C_PartyInfo.GetLootMethod() == Enum.LootMethod.Masterlooter
end

LP:On("LOOT_READY", function(auto)
	-- the event can come more than once for the same corpse
	if current or not auto or not LP.db.FASTLOOT or (LP.db.FASTLOOTKEY and not ByKey()) or MasterLoot() then return end
	local count = GetNumLootItems()
	if count == 0 then return end
	local corpse = {}
	current = corpse
	pressed = nil
	local all = true
	for slot = count, 1, -1 do
		-- locked: the group rolls for it
		if select(6, GetLootSlotInfo(slot)) then all = false else LootSlot(slot) end
	end
	if all then Veil() else Unveil() end
	C_Timer.After(WAIT, function()
		if current ~= corpse then return end
		current = nil
		Unveil()
	end)
end)

LP:On("LOOT_CLOSED", function()
	if not current then return end
	current = nil
	-- the window needs a moment to fade out
	C_Timer.After(0.3, function() if not current then Unveil() end end)
end)

-- Bags full, or an item that binds when it's taken: the player has to see the window.
LP:On("LOOT_BIND_CONFIRM", Unveil)
LP:On("UI_ERROR_MESSAGE", function(_, message)
	if current and not issecretvalue(message) and (message == ERR_INV_FULL or message == ERR_ITEM_MAX_COUNT) then Unveil() end
end)
