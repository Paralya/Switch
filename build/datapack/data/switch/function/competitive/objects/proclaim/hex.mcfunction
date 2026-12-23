
#> switch:competitive/objects/proclaim/hex
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/objects/use_hex_group [ as @a[tag=!detached] ]
#

title @s times 4 50 14
execute if score @s switch.lang matches 0 run title @s subtitle ["", {"nbt": "temp.actor.label_fr", "storage": "switch:competitive", "interpret": true}, " maudit ", {"nbt": "temp.aimed.label_fr", "storage": "switch:competitive", "interpret": true}, " pour 3 parties"]
execute if score @s switch.lang matches 1 run title @s subtitle ["", {"nbt": "temp.actor.label_en", "storage": "switch:competitive", "interpret": true}, " curses ", {"nbt": "temp.aimed.label_en", "storage": "switch:competitive", "interpret": true}, " for 3 games"]
execute if score @s switch.lang matches 0 run title @s title {"text": "MALÉDICTION", "color": "#B56BFF", "bold": true}
execute if score @s switch.lang matches 1 run title @s title {"text": "CURSE", "color": "#B56BFF", "bold": true}

