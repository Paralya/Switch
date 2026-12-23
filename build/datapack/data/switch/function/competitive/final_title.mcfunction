
#> switch:competitive/final_title
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/results [ as @a[tag=!detached] ]
#

title @s[scores={switch.lang=0,switch.competitive.place=0..}] title {"text":"Fin de la session","color":"#00E5FF","bold":true}
title @s[scores={switch.lang=1,switch.competitive.place=0..}] title {"text":"End of the session","color":"#00E5FF","bold":true}
title @s[scores={switch.lang=0,switch.competitive.place=1}] title {"text":"Victoire !","color":"#FFA600","bold":true}
title @s[scores={switch.lang=1,switch.competitive.place=1}] title {"text":"Victory!","color":"#FFA600","bold":true}
execute if score @s switch.competitive.place matches 1.. run function switch:competitive/final_rank
tellraw @s[scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Qui a utilisé quoi, et sur qui ? ", {"text": "[Récapitulatif]", "color": "#FFA600", "click_event": {"action": "run_command", "command": "/trigger switch.trigger.competitive set 25"}, "hover_event": {"action": "show_text", "value": "Lire toutes les actions de la session"}}]
tellraw @s[scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Who used what, and on whom? ", {"text": "[Recap]", "color": "#FFA600", "click_event": {"action": "run_command", "command": "/trigger switch.trigger.competitive set 25"}, "hover_event": {"action": "show_text", "value": "Read every action of the session"}}]

