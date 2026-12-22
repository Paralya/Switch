
#> switch:prestige/translations/last
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:prestige/menu
#

# French
tellraw @s[scores={switch.lang=0}] ["", "\n", {"text": "[", "color": "#B8860B"}, {"text": "Prestige", "color": "#FFA600"}, {"text": "]", "color": "#B8860B"}, {"text": " ", "color": "#AEBBD0"}, {"nbt": "shown.badge", "storage": "switch:prestige", "interpret": true}, {"text": " Prestige maximum atteint", "color": "#FFA600"}]
tellraw @s[scores={switch.lang=0}] ["", {"text": "+", "color": "#2EFF8B"}, {"score": {"name": "#bonus", "objective": "switch.data"}, "color": "#2EFF8B"}, {"text": " % de saphirs, pour toujours", "color": "#AEBBD0"}]
tellraw @s[scores={switch.lang=0}] ["", {"text": "Vos améliorations ne seront plus jamais effacées. ", "color": "#AEBBD0"}, {"text": "[Retour]", "color": "#FFA600", "click_event": {"action": "run_command", "command": "/trigger switch.trigger.shop set 1"}, "hover_event": {"action": "show_text", "value": {"text": "Revenir à la boutique", "color": "#AEBBD0"}}}]

# English
tellraw @s[scores={switch.lang=1}] ["", "\n", {"text": "[", "color": "#B8860B"}, {"text": "Prestige", "color": "#FFA600"}, {"text": "]", "color": "#B8860B"}, {"text": " ", "color": "#AEBBD0"}, {"nbt": "shown.badge", "storage": "switch:prestige", "interpret": true}, {"text": " Highest prestige reached", "color": "#FFA600"}]
tellraw @s[scores={switch.lang=1}] ["", {"text": "+", "color": "#2EFF8B"}, {"score": {"name": "#bonus", "objective": "switch.data"}, "color": "#2EFF8B"}, {"text": "% Sapphires, forever", "color": "#AEBBD0"}]
tellraw @s[scores={switch.lang=1}] ["", {"text": "Your upgrades will never be wiped again. ", "color": "#AEBBD0"}, {"text": "[Back]", "color": "#FFA600", "click_event": {"action": "run_command", "command": "/trigger switch.trigger.shop set 1"}, "hover_event": {"action": "show_text", "value": {"text": "Back to the shop", "color": "#AEBBD0"}}}]

