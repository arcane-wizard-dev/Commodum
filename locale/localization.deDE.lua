local _, COM = ...

if COM.State and COM.State.libraryIncompatible then return end

if GetLocale() ~= "deDE" then return end

local L = COM.Localization

-- Help

L["help.faq.poor-items.question"] = "Müssen graue Gegenstände einzeln markiert werden?"
L["help.faq.poor-items.answer"] = "Nein. Mit „Graue Gegenstände verkaufen“ verkauft Commodum beim Öffnen eines Händlerfensters alle verkäuflichen grauen Gegenstände aus den Taschen. Der Verkauf markierter Gegenstände lässt sich unabhängig davon ein- oder ausschalten."
L["help.faq.repair.question"] = "Wer bezahlt die automatische Reparatur?"
L["help.faq.repair.answer"] = "Commodum verwendet das Gold des aktuellen Charakters. Die Ausrüstung wird beim Öffnen eines Händlerfensters mit Reparaturfunktion repariert. Reicht das Gold nicht aus, erscheint eine Meldung im Chat."
L["help.faq.mark-items.question"] = "Wie lassen sich Gegenstände für den automatischen Verkauf markieren?"
L["help.faq.mark-items.answer"] = "Bei aktivierter Option „Markierte Gegenstände verkaufen“ genügt standardmäßig ein Rechtsklick bei gedrückter Alt-Taste auf einen Gegenstand in der Tasche. Dieselbe Tastenkombination entfernt die Markierung wieder."
L["help.faq.marked-copies.question"] = "Gilt eine Markierung nur für einen einzelnen Gegenstand?"
L["help.faq.marked-copies.answer"] = "Die Markierung gilt für alle Exemplare desselben Gegenstands, auch für später erhaltene. Commodum speichert die Markierungen für jeden Charakter getrennt."

-- Options

L["options.general"] = "Allgemeine Einstellungen"
L["options.general.minimap-button.name"] = "Minimap-Button"
L["options.general.minimap-button.tooltip"] = "Zeigt den Minimap-Button an."
L["options.general.debug-mode.name"] = "Debugmodus"
L["options.general.debug-mode.tooltip"] = "Zeigt Debugmeldungen der ausgewählten Stufe im Chat an."
L["options.general.debug-mode.level.name"] = "Debugstufe"
L["options.general.debug-mode.level.tooltip"] = "Einfach zeigt wichtige Meldungen. Erweitert zeigt zusätzlich technische Details."
L["options.general.debug-mode.level.value.basic"] = "Einfach"
L["options.general.debug-mode.level.value.advanced"] = "Erweitert"

L["options.quality-of-life"] = "Komfortfunktionen"
L["options.quality-of-life.section.interface"] = "Benutzeroberfläche"
L["options.quality-of-life.section.merchant"] = "Händleraktionen"
L["options.quality-of-life.military-time.name"] = "24-Stunden-Uhr"
L["options.quality-of-life.military-time.tooltip"] = "Verwendet die 24-Stunden-Anzeige für die Uhr im Spiel."
L["options.quality-of-life.watched-faction.name"] = "Ruffraktion automatisch beobachten"
L["options.quality-of-life.watched-faction.tooltip"] = "Wechselt die Rufleiste automatisch zu der Fraktion, deren Ruf sich geändert hat."
L["options.quality-of-life.hide-loot-toasts.name"] = "Beutebenachrichtigungen ausblenden"
L["options.quality-of-life.hide-loot-toasts.tooltip"] = "Blendet allgemeine Beutebenachrichtigungen für die ausgewählten Beutearten aus."
L["options.quality-of-life.hide-loot-toasts.types.name"] = "Benachrichtigungsarten"
L["options.quality-of-life.hide-loot-toasts.item.name"] = "Gegenstände"
L["options.quality-of-life.hide-loot-toasts.money.name"] = "Gold"
L["options.quality-of-life.hide-loot-toasts.currency.name"] = "Währungen"
L["options.quality-of-life.auto-repair.name"] = "Automatisch reparieren"
L["options.quality-of-life.auto-repair.tooltip"] = "Repariert beschädigte Gegenstände automatisch mit eigenem Gold, sobald das Fenster eines Händlers mit Reparaturfunktion geöffnet wird."
L["options.quality-of-life.auto-sell.name"] = "Markierte Gegenstände verkaufen"
L["options.quality-of-life.auto-sell.tooltip"] = "Verkauft alle Exemplare markierter Gegenstände automatisch, sobald ein Händlerfenster geöffnet wird. Gegenstände werden in den Taschen mit der ausgewählten Modifikatortaste + Rechtsklick markiert oder ihre Markierung wird entfernt. Die Markierungen werden immer getrennt für jeden Charakter gespeichert."

L["options.auto-sell.marking-modifier.name"] = "Modifikatortaste"
L["options.auto-sell.marking-modifier.tooltip"] = "Legt fest, welche Modifikatortaste zusammen mit einem Rechtsklick Gegenstände markiert oder ihre Markierung entfernt. Alt ist die konfliktärmste Voreinstellung; Strg und Umschalt können zusätzlich Standardaktionen von WoW auslösen."
L["options.auto-sell.poor.name"] = "Graue Gegenstände verkaufen"
L["options.auto-sell.poor.tooltip"] = "Verkauft alle Gegenstände der Qualitätsstufe Schlecht (grau) automatisch, sobald ein Händlerfenster geöffnet wird. Diese Einstellung funktioniert unabhängig vom Verkauf manuell markierter Gegenstände."

L["options.hdr"] = "HDR"
L["options.hdr.help"] = "Commodum liest und ändert die HDR-Einstellungen direkt in WoW. Die Werte sind unabhängig vom aktiven Commodum-Profil. Ein Profilwechsel oder das Zurücksetzen der Addoneinstellungen lässt sie unverändert."
L["options.hdr.output.name"] = "HDR-Ausgabe"
L["options.hdr.output.tooltip"] = "Aktiviert die HDR-Ausgabe, sofern der Monitor und die Grafikeinstellungen sie unterstützen."
L["options.hdr.manual-brightness.name"] = "Helligkeit manuell festlegen"
L["options.hdr.manual-brightness.tooltip"] = "Verwendet den eingestellten Wert anstelle der automatisch erkannten Helligkeit."
L["options.hdr.brightness.name"] = "Helligkeit"
L["options.hdr.brightness.tooltip"] = "Legt die Helligkeit für Referenzweiß in Nits fest."
L["options.hdr.manual-peak.name"] = "Spitzenhelligkeit manuell festlegen"
L["options.hdr.manual-peak.tooltip"] = "Verwendet den eingestellten Wert anstelle der automatisch erkannten Spitzenhelligkeit."
L["options.hdr.peak.name"] = "Spitzenhelligkeit"
L["options.hdr.peak.tooltip"] = "Legt die maximale Helligkeit des Monitors in Nits fest."
L["options.hdr.factor.name"] = "HDR-Faktor"
L["options.hdr.factor.tooltip"] = "Legt fest, wie viel heller Lichteffekte im Vergleich zu SDR sein dürfen. Die Spitzenhelligkeit des Monitors begrenzt den Effekt."
L["options.hdr.nits"] = "%d Nits"
L["options.hdr.decimal-separator"] = ","
L["options.hdr.failed"] = "WoW konnte die Einstellung „%s“ nicht ändern."

-- General

L["minimap-button.tooltip"] = "|cnLINK_FONT_COLOR:Rechtsklick|r zum Öffnen der Einstellungen."

-- Chat

L["auto-repair.chat.repaired"] = "Alle Gegenstände wurden automatisch für %s repariert."
L["auto-repair.chat.insufficient-funds"] = "Die Gegenstände konnten nicht automatisch repariert werden, da nicht genügend Gold vorhanden ist."
L["auto-sell.chat.marked"] = "%s wird künftig automatisch verkauft."
L["auto-sell.chat.unmarked"] = "%s wird nicht mehr automatisch verkauft."
L["auto-sell.chat.cannot-mark"] = "%s kann nicht für den automatischen Verkauf markiert werden, da der Gegenstand keinen Händlerwert besitzt."
L["auto-sell.chat.sold-one"] = "1 Gegenstand wurde automatisch für %s verkauft."
L["auto-sell.chat.sold-many"] = "%d Gegenstände wurden automatisch für %s verkauft."

-- Quality of Life

L["auto-sell.tooltip.marked"] = "Für den automatischen Verkauf markiert. %s + Rechtsklick: Markierung entfernen."
L["auto-sell.tooltip.unmarked"] = "%s + Rechtsklick: Für den automatischen Verkauf markieren."
L["auto-sell.marking-modifier.alt"] = "Alt"
L["auto-sell.marking-modifier.ctrl"] = "Strg"
L["auto-sell.marking-modifier.shift"] = "Umschalt"
