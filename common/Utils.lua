local addonName, COM = ...

if COM.State and COM.State.libraryIncompatible then return end

-- Library
local AWL = ArcaneWizardLibrary
local Addon = AWL:GetAddon(addonName)

-- Localization
local L = COM.Localization

-- Current module
local Utils = COM.Modules.Utils

-----------------------
--- Local Functions ---
-----------------------

local function PrintChatMessage(color, prefix, msg)
	DEFAULT_CHAT_FRAME:AddMessage(color:WrapTextInColorCode(prefix .. ": ") .. tostring(msg))
end

------------------------
--- Module Functions ---
------------------------

function Utils:PrintMessage(msg)
	PrintChatMessage(NORMAL_FONT_COLOR, addonName, msg)
end

function Utils:PrintDebug(msg, ...)
	if not COM.Settings.general["debug-mode"] then return end

	Addon:PrintDebug(msg, ...)
end

function Utils:PrintDebugAdvanced(msg, ...)
	if not COM.Settings.general["debug-mode"] or COM.Settings.general["debug-level"] ~= "advanced" then return end

	Addon:PrintDebug(msg, ...)
end

function Utils.OpenHelp()
	AWL.Frames:OpenSlashHelp(addonName, {SLASH_Commodum1, SLASH_Commodum2}, {
		{name = "log"},
		{name = "version"},
		{name = "profile"}
	}, {
		{id = "COM-001", question = L["help.faq.poor-items.question"], answer = L["help.faq.poor-items.answer"]},
		{id = "COM-002", question = L["help.faq.repair.question"], answer = L["help.faq.repair.answer"]},
		{id = "COM-003", question = L["help.faq.mark-items.question"], answer = L["help.faq.mark-items.answer"]},
		{id = "COM-004", question = L["help.faq.marked-copies.question"], answer = L["help.faq.marked-copies.answer"]}
	})
end

function Utils:OpenSettings()
	if not Addon:OpenCategory() then
		self:PrintDebug("In combat. The options menu cannot be opened.")

		return false
	end

	return true
end

function Utils:InitializeDatabase()
	local dbInit = Addon:InitializeOptions({
		databaseName = "Commodum_Options_v3",
		defaults = COM.OPTIONS_DEFAULTS,
		onOpenSettings = function()
			return self:OpenSettings()
		end
	})

	if not dbInit then
		return nil
	end

	COM.Settings.global = dbInit.global
	COM.Settings.general = dbInit.settings["general"]
	COM.Settings.qualityOfLife = dbInit.settings["quality-of-life"]

	if not Commodum_DataAutoSell then
		Commodum_DataAutoSell = {}
	end

	COM.Data.autoSell = Commodum_DataAutoSell

	return dbInit
end

function Utils:InitializeMinimapButton()
	self.minimapButton = Addon:RegisterMinimapButton({
		db = COM.Settings.general["minimap-button"],
		tooltip = L["minimap-button.tooltip"]
	})
end
