local _, COM = ...

if COM.State and COM.State.libraryIncompatible then return end

COM.Localization = setmetatable({}, {
	__index=function(self, key)
		rawset(self, key, key)

		geterrorhandler()("Commodum (Debug): Missing entry for '" .. tostring(key) .. "'")

		return key
	end
})

local L = COM.Localization

-- Help

L["help.faq.poor-items.question"] = "Does each gray item need to be marked for sale?"
L["help.faq.poor-items.answer"] = "No. With \"Sell Poor-Quality Items\" enabled, Commodum sells all gray items with a vendor price from the bags when a merchant window opens. Selling marked items is a separate option."
L["help.faq.repair.question"] = "Who pays for automatic repairs?"
L["help.faq.repair.answer"] = "Commodum uses the current character's gold when visiting a merchant who can repair equipment. If the character cannot afford the repair, a message appears in chat."
L["help.faq.mark-items.question"] = "How can an item be marked for automatic sale?"
L["help.faq.mark-items.answer"] = "With \"Sell Marked Items\" enabled, the default shortcut is Alt + right-click on an item in a bag. Using the same shortcut again removes the mark."
L["help.faq.marked-copies.question"] = "Does a mark apply to just one copy of an item?"
L["help.faq.marked-copies.answer"] = "The mark applies to every copy of that item, including copies obtained later. Commodum saves marks separately for each character."

-- Options

L["options.general"] = "General Options"
L["options.general.minimap-button.name"] = "Minimap Button"
L["options.general.minimap-button.tooltip"] = "Shows the minimap button."
L["options.general.debug-mode.name"] = "Debug Mode"
L["options.general.debug-mode.tooltip"] = "Shows debug messages for the selected level in the chat."
L["options.general.debug-mode.level.name"] = "Debug Level"
L["options.general.debug-mode.level.tooltip"] = "Basic shows important messages. Advanced also shows technical details."
L["options.general.debug-mode.level.value.basic"] = "Basic"
L["options.general.debug-mode.level.value.advanced"] = "Advanced"

L["options.quality-of-life"] = "Quality of Life"
L["options.quality-of-life.section.interface"] = "User Interface"
L["options.quality-of-life.section.merchant"] = "Merchant Actions"
L["options.quality-of-life.military-time.name"] = "24-Hour Clock"
L["options.quality-of-life.military-time.tooltip"] = "Uses the 24-hour clock for the in-game time display."
L["options.quality-of-life.watched-faction.name"] = "Auto-Watch Reputation"
L["options.quality-of-life.watched-faction.tooltip"] = "Automatically switches the reputation bar to the faction whose reputation changed."
L["options.quality-of-life.hide-loot-toasts.name"] = "Hide Loot Notifications"
L["options.quality-of-life.hide-loot-toasts.tooltip"] = "Hides general loot notifications for the selected loot types."
L["options.quality-of-life.hide-loot-toasts.types.name"] = "Notification Types"
L["options.quality-of-life.hide-loot-toasts.item.name"] = "Items"
L["options.quality-of-life.hide-loot-toasts.money.name"] = "Gold"
L["options.quality-of-life.hide-loot-toasts.currency.name"] = "Currencies"
L["options.quality-of-life.auto-repair.name"] = "Auto Repair"
L["options.quality-of-life.auto-repair.tooltip"] = "Automatically repairs damaged items using personal funds when a repair vendor window opens."
L["options.quality-of-life.auto-sell.name"] = "Sell Marked Items"
L["options.quality-of-life.auto-sell.tooltip"] = "Automatically sells every copy of marked items when a merchant window opens. Items in the bags are marked or unmarked with the selected modifier key + right-click. Item markings are always saved separately for each character."

L["options.auto-sell.marking-modifier.name"] = "Modifier Key"
L["options.auto-sell.marking-modifier.tooltip"] = "Sets the modifier key that marks or unmarks items when used with a right-click. Alt is the least conflicting default; Ctrl and Shift may also trigger standard World of Warcraft actions."
L["options.auto-sell.poor.name"] = "Sell Poor-Quality Items"
L["options.auto-sell.poor.tooltip"] = "Automatically sells every poor-quality (gray) item when a merchant window opens. This setting works independently from selling manually marked items."

L["options.hdr"] = "HDR"
L["options.hdr.help"] = "Commodum reads and changes HDR settings directly in WoW. These values are independent of the active Commodum profile. Switching profiles or resetting addon options leaves them unchanged."
L["options.hdr.output.name"] = "HDR Output"
L["options.hdr.output.tooltip"] = "Enables HDR output if the monitor and graphics settings support it."
L["options.hdr.manual-brightness.name"] = "Set Brightness Manually"
L["options.hdr.manual-brightness.tooltip"] = "Uses the selected brightness instead of the automatically detected value."
L["options.hdr.brightness.name"] = "Brightness"
L["options.hdr.brightness.tooltip"] = "Sets the brightness of reference white in nits."
L["options.hdr.manual-peak.name"] = "Set Peak Brightness Manually"
L["options.hdr.manual-peak.tooltip"] = "Uses the selected peak brightness instead of the automatically detected value."
L["options.hdr.peak.name"] = "Peak Brightness"
L["options.hdr.peak.tooltip"] = "Sets the monitor's maximum brightness in nits."
L["options.hdr.factor.name"] = "HDR Factor"
L["options.hdr.factor.tooltip"] = "Sets how much brighter lighting can be compared to SDR. The monitor's peak brightness limits the effect."
L["options.hdr.nits"] = "%d nits"
L["options.hdr.decimal-separator"] = "."
L["options.hdr.failed"] = "WoW could not change the setting \"%s\"."

-- General

L["minimap-button.tooltip"] = "|cnLINK_FONT_COLOR:Right-click|r to open the options."

-- Chat

L["auto-repair.chat.repaired"] = "Automatically repaired all items for %s."
L["auto-repair.chat.insufficient-funds"] = "Items could not be repaired automatically because there is not enough gold."
L["auto-sell.chat.marked"] = "%s will now be sold automatically."
L["auto-sell.chat.unmarked"] = "%s will no longer be sold automatically."
L["auto-sell.chat.cannot-mark"] = "%s cannot be marked for automatic selling because the item has no vendor value."
L["auto-sell.chat.sold-one"] = "Automatically sold 1 item for %s."
L["auto-sell.chat.sold-many"] = "Automatically sold %d items for %s."

-- Quality of Life

L["auto-sell.tooltip.marked"] = "Marked for automatic selling. %s + right-click: Remove mark."
L["auto-sell.tooltip.unmarked"] = "%s + right-click: Mark for automatic selling."
L["auto-sell.marking-modifier.alt"] = "Alt"
L["auto-sell.marking-modifier.ctrl"] = "Ctrl"
L["auto-sell.marking-modifier.shift"] = "Shift"
