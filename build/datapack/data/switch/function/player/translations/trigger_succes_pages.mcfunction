
#> switch:player/translations/trigger_succes_pages
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/trigger/succes/entry with storage switch:temp succes.nav
#
# @args		page (unknown)
#			pages (unknown)
#			next_page (unknown)
#			next (unknown)
#			prev_page (unknown)
#			prev (unknown)
#

$execute if score #succes_page switch.data matches 1 if score #succes_page switch.data = #succes_pages switch.data run tellraw @s[scores={switch.lang=0}] [{"text":"Page $(page) / $(pages)","color":"#AEBBD0"},{"text":" [Menu]","color":"#FFA600","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set 1"},"hover_event":{"action":"show_text","value":"Revenir au menu"}}]
$execute if score #succes_page switch.data matches 1 if score #succes_page switch.data < #succes_pages switch.data run tellraw @s[scores={switch.lang=0}] [{"text":"Page $(page) / $(pages)","color":"#AEBBD0"},{"text":" [Page $(next_page) >]","color":"#00E5FF","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set $(next)"}},{"text":" [Menu]","color":"#FFA600","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set 1"},"hover_event":{"action":"show_text","value":"Revenir au menu"}}]
$execute if score #succes_page switch.data matches 2.. if score #succes_page switch.data = #succes_pages switch.data run tellraw @s[scores={switch.lang=0}] [{"text":"[< Page $(prev_page)] ","color":"#00E5FF","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set $(prev)"}},{"text":"Page $(page) / $(pages)","color":"#AEBBD0"},{"text":" [Menu]","color":"#FFA600","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set 1"},"hover_event":{"action":"show_text","value":"Revenir au menu"}}]
$execute if score #succes_page switch.data matches 2.. if score #succes_page switch.data < #succes_pages switch.data run tellraw @s[scores={switch.lang=0}] [{"text":"[< Page $(prev_page)] ","color":"#00E5FF","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set $(prev)"}},{"text":"Page $(page) / $(pages)","color":"#AEBBD0"},{"text":" [Page $(next_page) >]","color":"#00E5FF","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set $(next)"}},{"text":" [Menu]","color":"#FFA600","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set 1"},"hover_event":{"action":"show_text","value":"Revenir au menu"}}]
$execute if score #succes_page switch.data matches 1 if score #succes_page switch.data = #succes_pages switch.data run tellraw @s[scores={switch.lang=1}] [{"text":"Page $(page) / $(pages)","color":"#AEBBD0"},{"text":" [Menu]","color":"#FFA600","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set 1"},"hover_event":{"action":"show_text","value":"Back to the menu"}}]
$execute if score #succes_page switch.data matches 1 if score #succes_page switch.data < #succes_pages switch.data run tellraw @s[scores={switch.lang=1}] [{"text":"Page $(page) / $(pages)","color":"#AEBBD0"},{"text":" [Page $(next_page) >]","color":"#00E5FF","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set $(next)"}},{"text":" [Menu]","color":"#FFA600","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set 1"},"hover_event":{"action":"show_text","value":"Back to the menu"}}]
$execute if score #succes_page switch.data matches 2.. if score #succes_page switch.data = #succes_pages switch.data run tellraw @s[scores={switch.lang=1}] [{"text":"[< Page $(prev_page)] ","color":"#00E5FF","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set $(prev)"}},{"text":"Page $(page) / $(pages)","color":"#AEBBD0"},{"text":" [Menu]","color":"#FFA600","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set 1"},"hover_event":{"action":"show_text","value":"Back to the menu"}}]
$execute if score #succes_page switch.data matches 2.. if score #succes_page switch.data < #succes_pages switch.data run tellraw @s[scores={switch.lang=1}] [{"text":"[< Page $(prev_page)] ","color":"#00E5FF","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set $(prev)"}},{"text":"Page $(page) / $(pages)","color":"#AEBBD0"},{"text":" [Page $(next_page) >]","color":"#00E5FF","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set $(next)"}},{"text":" [Menu]","color":"#FFA600","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set 1"},"hover_event":{"action":"show_text","value":"Back to the menu"}}]

