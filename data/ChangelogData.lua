local addonName, COM = ...

if COM.State and COM.State.libraryIncompatible then return end

local version = C_AddOns.GetAddOnMetadata(addonName, "Version") or ""
local buildDate = C_AddOns.GetAddOnMetadata(addonName, "X-BuildDate") or ""

COM.CHANGELOG = {
	notices = {},
	-- BEGIN GENERATED CHANGELOG
	{
		version = version,
		date = buildDate ~= "" and buildDate or nil,
		entries = {
			"Added: HDR - Adjust WoW's HDR output, brightness, peak brightness, and HDR factor independently of the active Commodum profile [forever]",
			"Updated: deDE, enUS, ruRU localizations",
			"Requires Arcane Wizard: Library revision 10 or later"
		}
	},
	{
		version = "v1.49",
		date = "2026-12-13",
		entries = {
			"Added: More questions and answers in the in-game help window",
			"Updated: deDE, enUS, ruRU localizations"
		}
	},
	{
		version = "v1.48",
		date = "2026-12-07",
		entries = {
			"Changed: Chat commands now ignore capitalization"
		}
	},
	{
		version = "v1.47",
		date = "2026-12-02",
		entries = {
			"Changed: The addon no longer loads in Talebound",
			"Removed: TOC version for patch 12.1.5 [retail]"
		}
	},
	{
		version = "v1.46",
		date = "2026-11-28",
		entries = {
			"Added: View and copy the last 250 debug messages from the addon settings, even after a reload or logout",
			"Requires Arcane Wizard: Library revision 9 or later"
		}
	},
	{
		version = "v1.45",
		date = "2026-11-25",
		entries = {
			"Added: In-game help answers common questions and explains each chat command. Open it from the addon settings or type the addon's slash command followed by 'help'",
			"Requires Arcane Wizard: Library revision 8 or later"
		}
	},
	{
		version = "v1.44",
		date = "2026-11-17",
		entries = {
			"Added: A help command lists available slash commands, and unknown commands show a hint in chat",
			"Requires Arcane Wizard: Library revision 6 or later"
		}
	},
	{
		version = "v1.43",
		date = "2026-11-14",
		entries = {
			"Changed: 24-Hour Clock and Auto-Watch Reputation are now disabled by default",
			"Minor code adjustments"
		}
	},
	{
		version = "v1.42",
		date = "2026-11-10",
		entries = {
			"Changed: Reworked the options menu to prevent errors in Blizzard's settings and added a button to restore default values",
			"Removed: Addon options from Blizzard's settings search",
			"Requires Arcane Wizard: Library revision 5 or later"
		}
	},
	{
		version = "v1.41",
		date = "2026-11-08",
		entries = {
			"Refactoring of the addon structure and source code"
		}
	}
	-- END GENERATED CHANGELOG
}
