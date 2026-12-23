
#> switch:competitive/objects/proclaim/theft
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/objects/use_theft_group [ as @a[tag=!detached] ]
#

title @s times 4 50 14
execute if score @s switch.lang matches 0 run title @s subtitle ["", {"nbt": "temp.actor.label_fr", "storage": "switch:competitive", "interpret": true}, " prend ", {"score": {"name": "#stolen", "objective": "switch.competitive"}, "color": "#FFE60A"}, " ", {"nbt": "temp.unit", "storage": "switch:competitive", "interpret": true}, " à ", {"nbt": "temp.aimed.label_fr", "storage": "switch:competitive", "interpret": true}]
execute if score @s switch.lang matches 1 run title @s subtitle ["", {"nbt": "temp.actor.label_en", "storage": "switch:competitive", "interpret": true}, " takes ", {"score": {"name": "#stolen", "objective": "switch.competitive"}, "color": "#FFE60A"}, " ", {"nbt": "temp.unit", "storage": "switch:competitive", "interpret": true}, " from ", {"nbt": "temp.aimed.label_en", "storage": "switch:competitive", "interpret": true}]
execute if score @s switch.lang matches 0 run title @s title {"text": "VOL !", "color": "#8CF03C", "bold": true}
execute if score @s switch.lang matches 1 run title @s title {"text": "THEFT!", "color": "#8CF03C", "bold": true}

