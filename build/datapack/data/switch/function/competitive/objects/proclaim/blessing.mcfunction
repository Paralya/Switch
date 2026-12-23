
#> switch:competitive/objects/proclaim/blessing
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/objects/use_blessing_group [ as @a[tag=!detached] ]
#

title @s times 4 50 14
execute if score @s switch.lang matches 0 run title @s subtitle ["", {"nbt": "temp.actor.label_fr", "storage": "switch:competitive", "interpret": true}, " : points x1.5 pendant 3 parties"]
execute if score @s switch.lang matches 1 run title @s subtitle ["", {"nbt": "temp.actor.label_en", "storage": "switch:competitive", "interpret": true}, ": points x1.5 for 3 games"]
execute if score @s switch.lang matches 0 run title @s title {"text": "BÉNÉDICTION", "color": "#FFE04A", "bold": true}
execute if score @s switch.lang matches 1 run title @s title {"text": "BLESSING", "color": "#FFE04A", "bold": true}

