-- Key combinations: Ctrl+Alt, Ctrl+Shift, Alt+Shift, Ctrl+Alt+Shift.
local _, ns = ...
local LP = ns.LP

-- Windows Ctrl+Alt may confirm. Deleting, quitting, leaving and the like stay out on purpose.
local CONFIRM = {"CONFIRM_LOOT_ROLL", "LOOT_BIND", "CONFIRM_SUMMON", "RESURRECT", "RESURRECT_NO_SICKNESS", "RESURRECT_NO_TIMER",
	"PARTY_INVITE", "QUEST_ACCEPT", "DUEL_REQUESTED", "CONFIRM_BINDER", "GOSSIP_CONFIRM", "EQUIP_BIND", "AUTOEQUIP_BIND", "USE_BIND"}

local function ConfirmPopup()
	for _, which in ipairs(CONFIRM) do
		local dialog = StaticPopup_FindVisible(which)
		local button = dialog and dialog:GetButton1()
		if button and button:IsShown() and button:IsEnabled() then
			button:Click()
			return true
		end
	end
	local death = StaticPopup_FindVisible("DEATH")
	if death then
		-- a soulstone (second button) comes before releasing
		for _, button in ipairs({death:GetButton2(), death:GetButton1()}) do
			if button and button:IsShown() and button:IsEnabled() then
				button:Click()
				return true
			end
		end
	end
	return false
end

local function FriendlyPlayer()
	return UnitExists("target") and UnitIsPlayer("target") and not UnitIsUnit("target", "player") and UnitIsFriend("player", "target")
end

-- first: the keys have just been pressed; otherwise they are still held
local function CtrlAlt(first)
	if LP:RollGreens() or ConfirmPopup() then return end
	if InCombatLockdown() then return end
	if TradeFrame:IsShown() then
		if first or TradeFrameTradeButton:IsEnabled() then LP:Call("AcceptTrade") end
	elseif not first then
		return
	elseif SendMailFrame and SendMailFrame:IsVisible() then
		if SendMailMailButton:IsEnabled() then SendMailMailButton:Click() end
	elseif FriendlyPlayer() and CheckInteractDistance("target", 2) then
		LP:Call("InitiateTrade", "target")
	end
end

local ACTIONS = {
	CA = {hold = 0.2, again = 1, run = CtrlAlt},
	CS = {hold = 0.2, run = function()
		if not InCombatLockdown() and FriendlyPlayer() then LP:Call("FollowUnit", GetUnitName("target", true), true) end
	end},
	AS = {hold = 0.2, run = function()
		if not InCombatLockdown() and UnitExists("target") and UnitIsPlayer("target") then InspectUnit("target") end
	end},
	CAS = {hold = 0.8, run = function()
		if not InCombatLockdown() then LP:Call("Logout") end
	end},
}

local combo, since, nextRun, first = "", 0, 0, true
local throttle = 0
local frame = CreateFrame("Frame")
frame:SetScript("OnUpdate", function(_, elapsed)
	throttle = throttle + elapsed
	if throttle < 0.05 then return end
	throttle = 0
	local now = GetTime()
	local held = (IsControlKeyDown() and "C" or "") .. (IsAltKeyDown() and "A" or "") .. (IsShiftKeyDown() and "S" or "")
	if held ~= combo then
		combo, since, first = held, now, true
		local action = ACTIONS[held]
		nextRun = action and now + action.hold or math.huge
		return
	end
	if now < nextRun then return end
	local action = ACTIONS[combo]
	-- AltGr is Ctrl+Alt on many keyboards: never act while something is being typed
	if not action or not LP.db or not LP.db.SPECIALKEY or GetCurrentKeyBoardFocus() then
		nextRun = now + 0.5
		return
	end
	local wasFirst = first
	first = false
	nextRun = action.again and now + action.again or math.huge
	action.run(wasFirst)
end)
