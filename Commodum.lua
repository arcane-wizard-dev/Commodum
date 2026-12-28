local addonName, COM = ...

if COM.State and COM.State.libraryIncompatible then return end

-- Library
local AWL = ArcaneWizardLibrary
local Addon = AWL:GetAddon(addonName)

-- Module imports
local Options = COM.Modules.Options
local QualityOfLife = COM.Modules.QualityOfLife
local Utils = COM.Modules.Utils

-- Variables
local isInitialized = false

--------------
--- Frames ---
--------------

local CommodumFrame = CreateFrame("Frame", "Commodum")

-----------------------
--- Local Functions ---
-----------------------

local function SlashCommand(msg)
	if not isInitialized then return end

	local command = strtrim(msg or ""):lower()

	if command == "" then
		Utils:OpenSettings()
	elseif command == "changelog" then
		AWL.Frames:OpenChangelog(addonName, COM.CHANGELOG)
	elseif command == "log" then
		AWL.Frames:OpenDebugHistory(addonName)
	elseif command == "version" then
		Addon:PrintVersion()
	elseif command == "profile" then
		Addon:PrintActiveProfile()
	elseif command == "help" then
		Utils.OpenHelp()
	else
		Addon:PrintSlashHelp(SLASH_Commodum1)
	end
end

------------------------
--- Public Functions ---
------------------------

function CommodumFrame:OnEvent(event, ...)
	self[event](self, event, ...)
end

function CommodumFrame:ADDON_LOADED(_, addOnName)
	if addOnName ~= addonName or isInitialized then return end

	local dbInit = Utils:InitializeDatabase()

	if not dbInit then
		Addon:AbortInitialization(self)

		return
	end

	Utils:InitializeMinimapButton()
	Options:Initialize()
	QualityOfLife:InitializeAutoSell()

	if AWL.GAME_TYPE_RETAIL then
		QualityOfLife:ApplyLootToastSetting()
	end

	Addon:OpenSettingsOnLoading()

	isInitialized = true

	Utils:PrintDebugAdvanced(
		"InitializeDatabase: key=%s, createdProfile=%s, createdProfileKey=%s, cleanedOptions=%s, activeProfile=%s",
		dbInit.characterGUID,
		dbInit.createdProfile,
		dbInit.createdProfileKey,
		dbInit.cleanedOptions,
		dbInit.activeProfile
	)
	Utils:PrintDebug("Addon fully loaded.")
end

function CommodumFrame:PLAYER_ENTERING_WORLD(_, isInitialLogin, isReloadingUi)
	Utils:PrintDebugAdvanced(
		"Event 'PLAYER_ENTERING_WORLD' fired. Payload: isInitialLogin=%s, isReloadingUi=%s",
		isInitialLogin, isReloadingUi
	)

	QualityOfLife:ApplyMilitaryTimeSetting()
end

function CommodumFrame:FACTION_STANDING_CHANGED(_, factionID, updatedStanding)
	Utils:PrintDebugAdvanced(
		"Event 'FACTION_STANDING_CHANGED' fired. Payload: factionID=%s, updatedStanding=%s",
		factionID, updatedStanding
	)

	QualityOfLife:WatchFaction(factionID)
end

function CommodumFrame:MERCHANT_SHOW()
	QualityOfLife:RepairItemsAutomatically()
	QualityOfLife:StartAutoSell()
end

function CommodumFrame:MERCHANT_CLOSED()
	QualityOfLife:StopAutoSell()
end

function CommodumFrame:SHOW_LOOT_TOAST(
	_,
	typeIdentifier,
	itemLink,
	quantity,
	specID,
	sex,
	personalLootToast,
	toastMethod,
	lessAwesome,
	upgraded,
	corrupted
)
	Utils:PrintDebugAdvanced(
		"Event 'SHOW_LOOT_TOAST' fired. Payload: typeIdentifier=%s, itemLink=%s, quantity=%s, specID=%s, sex=%s, personalLootToast=%s, toastMethod=%s, lessAwesome=%s, upgraded=%s, corrupted=%s",
		typeIdentifier,
		itemLink,
		quantity,
		specID,
		sex,
		personalLootToast,
		toastMethod,
		lessAwesome,
		upgraded,
		corrupted
	)

	QualityOfLife:HandleLootToast(
		typeIdentifier,
		itemLink,
		quantity,
		specID,
		sex,
		personalLootToast,
		toastMethod,
		lessAwesome,
		upgraded,
		corrupted
	)
end

if AWL.GAME_TYPE_RETAIL then
	CommodumFrame:RegisterEvent("SHOW_LOOT_TOAST")
end

CommodumFrame:RegisterEvent("ADDON_LOADED")
CommodumFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
CommodumFrame:RegisterEvent("FACTION_STANDING_CHANGED")
CommodumFrame:RegisterEvent("MERCHANT_SHOW")
CommodumFrame:RegisterEvent("MERCHANT_CLOSED")

CommodumFrame:SetScript("OnEvent", CommodumFrame.OnEvent)

SLASH_Commodum1, SLASH_Commodum2 = "/com", "/commodum"

SlashCmdList["Commodum"] = SlashCommand
