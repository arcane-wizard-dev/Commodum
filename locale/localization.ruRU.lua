local _, COM = ...

if COM.State and COM.State.libraryIncompatible then return end

if GetLocale() ~= "ruRU" then return end

local L = COM.Localization

-- Help

L["help.faq.poor-items.question"] = "Нужно ли отмечать каждый серый предмет для продажи?"
L["help.faq.poor-items.answer"] = "Нет. Если включён параметр «Продавать предметы низкого качества», при открытии окна торговца Commodum продаёт все серые предметы из сумок, у которых есть цена продажи. Продажа отмеченных предметов включается отдельно."
L["help.faq.repair.question"] = "Кто оплачивает автоматический ремонт?"
L["help.faq.repair.answer"] = "Commodum оплачивает ремонт золотом текущего персонажа при открытии окна торговца, который ремонтирует снаряжение. Если золота не хватает, в чате появляется сообщение."
L["help.faq.mark-items.question"] = "Как отметить предмет для автоматической продажи?"
L["help.faq.mark-items.answer"] = "Если включён параметр «Продавать отмеченные предметы», по умолчанию предмет в сумке можно отметить правой кнопкой мыши при зажатой клавише Alt. Повторный щелчок с Alt снимает отметку."
L["help.faq.marked-copies.question"] = "Отметка действует только на один экземпляр предмета?"
L["help.faq.marked-copies.answer"] = "Отметка распространяется на все экземпляры этого предмета, в том числе полученные позже. Commodum хранит отметки отдельно для каждого персонажа."

-- Options

L["options.general"] = "Общие параметры"
L["options.general.minimap-button.name"] = "Кнопка у мини-карты"
L["options.general.minimap-button.tooltip"] = "Показывает кнопку у мини-карты."
L["options.general.debug-mode.name"] = "Режим отладки"
L["options.general.debug-mode.tooltip"] = "Показывает в чате отладочные сообщения выбранного уровня."
L["options.general.debug-mode.level.name"] = "Уровень отладки"
L["options.general.debug-mode.level.tooltip"] = "Базовый уровень показывает основные сообщения. Расширенный также показывает технические подробности."
L["options.general.debug-mode.level.value.basic"] = "Базовый"
L["options.general.debug-mode.level.value.advanced"] = "Расширенный"

L["options.quality-of-life"] = "Удобство игры"
L["options.quality-of-life.section.interface"] = "Интерфейс"
L["options.quality-of-life.section.merchant"] = "Действия у торговцев"
L["options.quality-of-life.military-time.name"] = "24-часовой формат времени"
L["options.quality-of-life.military-time.tooltip"] = "Использует 24-часовой формат для отображения игрового времени."
L["options.quality-of-life.watched-faction.name"] = "Автоотслеживание репутации"
L["options.quality-of-life.watched-faction.tooltip"] = "Автоматически включает отслеживание фракции, репутация с которой изменилась."
L["options.quality-of-life.hide-loot-toasts.name"] = "Скрывать уведомления о добыче"
L["options.quality-of-life.hide-loot-toasts.tooltip"] = "Скрывает обычные уведомления о получении добычи выбранных типов."
L["options.quality-of-life.hide-loot-toasts.types.name"] = "Типы уведомлений"
L["options.quality-of-life.hide-loot-toasts.item.name"] = "Предметы"
L["options.quality-of-life.hide-loot-toasts.money.name"] = "Золото"
L["options.quality-of-life.hide-loot-toasts.currency.name"] = "Валюты"
L["options.quality-of-life.auto-repair.name"] = "Автоматический ремонт"
L["options.quality-of-life.auto-repair.tooltip"] = "Автоматически ремонтирует повреждённые предметы за личные средства при открытии окна торговца, предоставляющего ремонт."
L["options.quality-of-life.auto-sell.name"] = "Продавать отмеченные предметы"
L["options.quality-of-life.auto-sell.tooltip"] = "Автоматически продаёт все экземпляры отмеченных предметов при открытии окна торговца. Отметка ставится или снимается щелчком правой кнопки мыши по предмету в сумке с выбранной клавишей-модификатором. Отметки предметов всегда сохраняются отдельно для каждого персонажа."

L["options.auto-sell.marking-modifier.name"] = "Клавиша-модификатор"
L["options.auto-sell.marking-modifier.tooltip"] = "Определяет клавишу, которая вместе с правой кнопкой мыши ставит или снимает отметку предмета. По умолчанию используется Alt, поскольку эта клавиша реже вызывает конфликты. Ctrl и Shift также могут выполнять стандартные действия World of Warcraft."
L["options.auto-sell.poor.name"] = "Продавать предметы низкого качества"
L["options.auto-sell.poor.tooltip"] = "Автоматически продаёт все предметы низкого качества (серые) при открытии окна торговца. Этот параметр работает независимо от продажи предметов, отмеченных вручную."

L["options.hdr"] = "HDR"
L["options.hdr.help"] = "Commodum считывает и изменяет настройки HDR непосредственно в WoW. Значения не зависят от активного профиля Commodum и сохраняются при смене профиля или сбросе настроек аддона."
L["options.hdr.output.name"] = "Вывод в HDR"
L["options.hdr.output.tooltip"] = "Включает вывод в HDR, если его поддерживают монитор и настройки графики."
L["options.hdr.manual-brightness.name"] = "Задать яркость вручную"
L["options.hdr.manual-brightness.tooltip"] = "Использует заданную яркость вместо автоматически определённой."
L["options.hdr.brightness.name"] = "Яркость"
L["options.hdr.brightness.tooltip"] = "Задаёт яркость эталонного белого цвета в нитах."
L["options.hdr.manual-peak.name"] = "Задать пиковую яркость вручную"
L["options.hdr.manual-peak.tooltip"] = "Использует заданную пиковую яркость вместо автоматически определённой."
L["options.hdr.peak.name"] = "Пиковая яркость"
L["options.hdr.peak.tooltip"] = "Задаёт максимальную яркость монитора в нитах."
L["options.hdr.factor.name"] = "Коэффициент HDR"
L["options.hdr.factor.tooltip"] = "Определяет, насколько ярче может быть освещение по сравнению с SDR. Эффект ограничен пиковой яркостью монитора."
L["options.hdr.nits"] = "%d нит"
L["options.hdr.decimal-separator"] = ","
L["options.hdr.failed"] = "Не удалось изменить настройку «%s» в WoW."

-- General

L["minimap-button.tooltip"] = "|cnLINK_FONT_COLOR:Щёлкните правой кнопкой мыши|r, чтобы открыть настройки."

-- Chat

L["auto-repair.chat.repaired"] = "Все предметы автоматически отремонтированы за %s."
L["auto-repair.chat.insufficient-funds"] = "Не удалось автоматически отремонтировать предметы: недостаточно золота."
L["auto-sell.chat.marked"] = "%s теперь будет продаваться автоматически."
L["auto-sell.chat.unmarked"] = "%s больше не будет продаваться автоматически."
L["auto-sell.chat.cannot-mark"] = "%s нельзя отметить для автоматической продажи: торговцы не покупают этот предмет."
L["auto-sell.chat.sold-one"] = "Автоматически продан 1 предмет за %s."
L["auto-sell.chat.sold-many"] = "Автоматически продано предметов: %d. Выручено: %s."

-- Quality of Life

L["auto-sell.tooltip.marked"] = "Отмечено для автоматической продажи. %s + правая кнопка мыши: снять отметку."
L["auto-sell.tooltip.unmarked"] = "%s + правая кнопка мыши: отметить для автоматической продажи."
L["auto-sell.marking-modifier.alt"] = "Alt"
L["auto-sell.marking-modifier.ctrl"] = "Ctrl"
L["auto-sell.marking-modifier.shift"] = "Shift"
