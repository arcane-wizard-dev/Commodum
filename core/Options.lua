local addonName, COM = ...

if COM.State and COM.State.libraryIncompatible then return end

-- Library
local AWL = ArcaneWizardLibrary
local Addon = AWL:GetAddon(addonName)

-- Localization
local L = COM.Localization

-- Current module
local Options = COM.Modules.Options

-- Module imports
local HDRRanges = COM.HDR_RANGES
local QualityOfLife = COM.Modules.QualityOfLife
local Utils = COM.Modules.Utils

-- Variables
local minimapButtonProxy = setmetatable({}, {
	__index = function(_, key)
		if key == "hide" then
			return not COM.Settings.general["minimap-button"]["hide"]
		end
	end,
	__newindex = function(_, key, value)
		if key ~= "hide" then
			return
		end

		COM.Settings.general["minimap-button"]["hide"] = not value

		if value then
			Utils.minimapButton:Show(addonName)
		else
			Utils.minimapButton:Hide(addonName)
		end
	end,
})

-----------------------
--- Local Functions ---
-----------------------

local function ShowHDRError(name)
	Utils:PrintMessage(L["options.hdr.failed"]:format(name))
end

local function FormatHDRBrightness(value)
	return L["options.hdr.nits"]:format(value)
end

local function FormatHDRFactor(value)
	local text = string.format("%.6f", value):gsub("0+$", ""):gsub("%.$", "")

	return (text:gsub("%.", L["options.hdr.decimal-separator"]))
end

------------------------
--- Module Functions ---
------------------------

function Options:Initialize()
	local category, layout = AWL.Settings:CreateCategory(addonName)

	layout:AddInitializer(CreateSettingsListSectionHeaderInitializer(L["options.general"]))

	-- Minimap Button
	AWL.Settings:AddCheckbox(category, {
		variableTable	= minimapButtonProxy,
		settingKey		= addonName .. "_hide",
		variableName	= "hide",
		name			= L["options.general.minimap-button.name"],
		tooltip			= L["options.general.minimap-button.tooltip"],
		default			= not COM.OPTIONS_DEFAULTS.general["minimap-button"].hide
	})

	-- Debug Mode
	AWL.Settings:AddCheckboxDropdownCombo(category, layout, {
		variableTable			= COM.Settings.general,
		checkboxSettingKey		= addonName .. "_debug-mode",
		checkboxVariableName	= "debug-mode",
		checkboxName			= L["options.general.debug-mode.name"],
		checkboxTooltip			= L["options.general.debug-mode.tooltip"],
		checkboxDefault			= COM.OPTIONS_DEFAULTS.general["debug-mode"],
		dropdownSettingKey		= addonName .. "_debug-level",
		dropdownVariableName	= "debug-level",
		dropdownName			= L["options.general.debug-mode.level.name"],
		dropdownTooltip			= L["options.general.debug-mode.level.tooltip"],
		dropdownDefault			= COM.OPTIONS_DEFAULTS.general["debug-level"],
		dropdownOptions			= {
			{value = "basic", label = L["options.general.debug-mode.level.value.basic"]},
			{value = "advanced", label = L["options.general.debug-mode.level.value.advanced"]}
		}
	})

	-- Debug History
	AWL.Settings:AddDebugHistoryButton(layout, addonName)

	layout:AddInitializer(CreateSettingsListSectionHeaderInitializer(L["options.quality-of-life"]))

	local _, isInterfaceExpanded = AWL.Settings:AddExpandableHeader(layout, L["options.quality-of-life.section.interface"])

	-- Military Time
	AWL.Settings:AddCheckbox(category, {
		variableTable	= COM.Settings.qualityOfLife,
		settingKey		= addonName .. "_military-time",
		variableName	= "military-time",
		name			= L["options.quality-of-life.military-time.name"],
		tooltip			= L["options.quality-of-life.military-time.tooltip"],
		default			= COM.OPTIONS_DEFAULTS["quality-of-life"]["military-time"],
		onClick			= function()
			QualityOfLife:ApplyMilitaryTimeSetting()
		end,
		shownPredicate	= isInterfaceExpanded
	})

	-- Watched Faction
	AWL.Settings:AddCheckbox(category, {
		variableTable	= COM.Settings.qualityOfLife,
		settingKey		= addonName .. "_watched-faction",
		variableName	= "watched-faction",
		name			= L["options.quality-of-life.watched-faction.name"],
		tooltip			= L["options.quality-of-life.watched-faction.tooltip"],
		default			= COM.OPTIONS_DEFAULTS["quality-of-life"]["watched-faction"],
		shownPredicate	= isInterfaceExpanded
	})

	if AWL.GAME_TYPE_RETAIL then
		-- Hide Loot Toasts
		local optionKeys = {}
		local options = {}

		for position, option in ipairs(COM.LOOT_TOAST_OPTIONS) do
			optionKeys[position] = option.variableName
			options[position] = {
				value = position,
				label = L[option.localizationKey .. ".name"]
			}
		end

		local selectionKey = "hide-loot-toast-types"
		local variables = AWL.Settings:CreateMultiSelectProxy(COM.Settings.qualityOfLife, selectionKey, optionKeys)
		local defaults = AWL.Settings:CreateMultiSelectProxy(COM.OPTIONS_DEFAULTS["quality-of-life"], selectionKey, optionKeys)

		AWL.Settings:AddCheckboxDropdownCombo(category, layout, {
			variableTable			= variables,
			checkboxSettingKey		= addonName .. "_hide-loot-toasts",
			checkboxVariableName	= "hide-loot-toasts",
			checkboxName			= L["options.quality-of-life.hide-loot-toasts.name"],
			checkboxTooltip			= L["options.quality-of-life.hide-loot-toasts.tooltip"],
			checkboxDefault			= COM.OPTIONS_DEFAULTS["quality-of-life"]["hide-loot-toasts"],
			checkboxOnClick			= function()
				QualityOfLife:ApplyLootToastSetting()
			end,
			dropdownSettingKey		= addonName .. "_" .. selectionKey,
			dropdownVariableName	= selectionKey,
			dropdownName			= L["options.quality-of-life.hide-loot-toasts.types.name"],
			dropdownTooltip			= L["options.quality-of-life.hide-loot-toasts.tooltip"],
			dropdownDefault			= defaults[selectionKey],
			dropdownOptions			= options,
			multiSelect				= true,
			shownPredicate			= isInterfaceExpanded
		})
	end

	local _, isMerchantExpanded = AWL.Settings:AddExpandableHeader(layout, L["options.quality-of-life.section.merchant"])

	-- Automatically Repair Items
	AWL.Settings:AddCheckbox(category, {
		variableTable	= COM.Settings.qualityOfLife,
		settingKey		= addonName .. "_auto-repair",
		variableName	= "auto-repair",
		name			= L["options.quality-of-life.auto-repair.name"],
		tooltip			= L["options.quality-of-life.auto-repair.tooltip"],
		default			= COM.OPTIONS_DEFAULTS["quality-of-life"]["auto-repair"],
		shownPredicate	= isMerchantExpanded
	})

	-- Automatically Sell Poor-Quality Items
	AWL.Settings:AddCheckbox(category, {
		variableTable	= COM.Settings.qualityOfLife,
		settingKey		= addonName .. "_auto-sell-poor",
		variableName	= "auto-sell-poor",
		name			= L["options.auto-sell.poor.name"],
		tooltip			= L["options.auto-sell.poor.tooltip"],
		default			= COM.OPTIONS_DEFAULTS["quality-of-life"]["auto-sell-poor"],
		shownPredicate	= isMerchantExpanded
	})

	-- Automatically Sell Marked Items
	AWL.Settings:AddCheckboxDropdownCombo(category, layout, {
		variableTable			= COM.Settings.qualityOfLife,
		checkboxSettingKey		= addonName .. "_auto-sell",
		checkboxVariableName	= "auto-sell",
		checkboxName			= L["options.quality-of-life.auto-sell.name"],
		checkboxTooltip			= L["options.quality-of-life.auto-sell.tooltip"],
		checkboxDefault			= COM.OPTIONS_DEFAULTS["quality-of-life"]["auto-sell"],
		dropdownSettingKey		= addonName .. "_auto-sell-marking-modifier",
		dropdownVariableName	= "auto-sell-marking-modifier",
		dropdownName			= L["options.auto-sell.marking-modifier.name"],
		dropdownTooltip			= L["options.auto-sell.marking-modifier.tooltip"],
		dropdownDefault			= COM.OPTIONS_DEFAULTS["quality-of-life"]["auto-sell-marking-modifier"],
		dropdownOptions			= {
			{value = "ALT", label = L["auto-sell.marking-modifier.alt"]},
			{value = "CTRL", label = L["auto-sell.marking-modifier.ctrl"]},
			{value = "SHIFT", label = L["auto-sell.marking-modifier.shift"]}
		},
		shownPredicate			= isMerchantExpanded
	})

	-- HDR
	if AWL.GAME_TYPE_FOREVER and C_CVar and C_CVar.GetCVar("HDROutput") then
		local hdrHeader = Settings.CreateElementInitializer("Commodum_HDRHeader", {name = L["options.hdr"]})
		hooksecurefunc(hdrHeader, "InitFrame", function(_, frame)
			AWL.Controls:AttachInfoTooltip(frame.InfoButton, function() return L["options.hdr.help"] end)
		end)
		layout:AddInitializer(hdrHeader)

		-- HDR Output
		local outputInit, output = AWL.Settings:AddCVarCheckbox(category, {
			settingKey		= addonName .. "_hdr-output",
			cvar			= "HDROutput",
			name			= L["options.hdr.output.name"],
			tooltip			= L["options.hdr.output.tooltip"],
			onError			= ShowHDRError
		})

		local function IsHDROutputEnabled()
			return output and output:GetValue()
		end

		-- Manual Brightness
		AWL.Settings:AddCVarCheckboxSliderCombo(category, {
			checkbox		= {
				settingKey	= addonName .. "_hdr-manual-brightness",
				cvar		= "useHDRBrightness",
				name		= L["options.hdr.manual-brightness.name"],
				tooltip		= L["options.hdr.manual-brightness.tooltip"],
				onError		= ShowHDRError
			},
			slider			= {
				settingKey	= addonName .. "_hdr-brightness",
				cvar		= "HDRBrightness",
				name		= L["options.hdr.brightness.name"],
				tooltip		= L["options.hdr.brightness.tooltip"],
				minValue	= HDRRanges.brightness.minimum,
				maxValue	= HDRRanges.brightness.maximum,
				step		= HDRRanges.brightness.step,
				formatter	= FormatHDRBrightness,
				onError		= ShowHDRError
			},
			parentInit		= outputInit,
			parentCondition	= IsHDROutputEnabled
		})

		-- Manual Peak Brightness
		AWL.Settings:AddCVarCheckboxSliderCombo(category, {
			checkbox		= {
				settingKey	= addonName .. "_hdr-manual-peak",
				cvar		= "useHDRPeakBrightness",
				name		= L["options.hdr.manual-peak.name"],
				tooltip		= L["options.hdr.manual-peak.tooltip"],
				onError		= ShowHDRError
			},
			slider			= {
				settingKey	= addonName .. "_hdr-peak",
				cvar		= "HDRPeakBrightness",
				name		= L["options.hdr.peak.name"],
				tooltip		= L["options.hdr.peak.tooltip"],
				minValue	= HDRRanges.peakBrightness.minimum,
				maxValue	= HDRRanges.peakBrightness.maximum,
				fixedRange	= true,
				step		= HDRRanges.peakBrightness.step,
				formatter	= FormatHDRBrightness,
				onError		= ShowHDRError
			},
			parentInit		= outputInit,
			parentCondition	= IsHDROutputEnabled
		})

		-- HDR Factor
		AWL.Settings:AddCVarSlider(category, {
			settingKey		= addonName .. "_hdr-factor",
			cvar			= "HDRFactor",
			name			= L["options.hdr.factor.name"],
			tooltip			= L["options.hdr.factor.tooltip"],
			minValue		= HDRRanges.factor.minimum,
			maxValue		= HDRRanges.factor.maximum,
			fixedRange		= true,
			step			= HDRRanges.factor.step,
			formatter		= FormatHDRFactor,
			valueFormat		= "%.1f",
			onError			= ShowHDRError,
			parentInit		= outputInit,
			parentCondition	= IsHDROutputEnabled
		})
	end

	-- Profiles Section
	AWL.Settings:AddProfilesSection(layout, {
		useAccountProfile			= Addon:IsAccountProfile(),
		onSwitchProfile				= function()
			Addon:ToggleProfileMode()
			ReloadUI()
		end,
		onDeleteCharacterProfiles	= function()
			Addon:ResetAllCharacterProfiles()
			ReloadUI()
		end
	})

	-- About Section
	AWL.Settings:AddAboutSection(layout, addonName, COM.CHANGELOG, Utils.OpenHelp)

	Settings.RegisterAddOnCategory(category)

	Addon:SetMainCategoryId(category:GetID())
end
