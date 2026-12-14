local _, COM = ...

if COM.State and COM.State.libraryIncompatible then return end

COM.LOOT_TOAST_OPTIONS = {
	{variableName = "hide-loot-toasts-item", localizationKey = "options.quality-of-life.hide-loot-toasts.item"},
	{variableName = "hide-loot-toasts-money", localizationKey = "options.quality-of-life.hide-loot-toasts.money"},
	{variableName = "hide-loot-toasts-currency", localizationKey = "options.quality-of-life.hide-loot-toasts.currency"}
}

-- HDR slider ranges
COM.HDR_RANGES = {
	brightness = {minimum = 1, maximum = 1000, step = 1},
	peakBrightness = {minimum = 1, maximum = 2000, step = 1},
	factor = {minimum = 1, maximum = 2, step = 0.1}
}

COM.OPTIONS_DEFAULTS = {
	["general"] = {
		["minimap-button"] = {
			["hide"] = false,
			["minimapPos"] = 225,
			["lock"] = false,
			["showInCompartment"] = false
		},
		["debug-mode"] = false,
		["debug-level"] = "basic",
	},
	["quality-of-life"] = {
		["military-time"] = false,
		["watched-faction"] = false,
		["hide-loot-toasts"] = false,
		["hide-loot-toasts-item"] = false,
		["hide-loot-toasts-money"] = false,
		["hide-loot-toasts-currency"] = false,
		["auto-repair"] = false,
		["auto-sell-poor"] = false,
		["auto-sell"] = false,
		["auto-sell-marking-modifier"] = "ALT",
	},
}
