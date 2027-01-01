
#> switch:competitive/objects/proclaim/theft
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/use_theft_group
#

title @a[tag=!detached] times 4 50 14

title @a[tag=!detached,scores={switch.lang=0}] subtitle ["", {"nbt": "temp.actor.label_fr", "storage": "switch:competitive", "interpret": true}, " prend ", {"score": {"name": "#stolen", "objective": "switch.competitive"}, "color": "#FFE60A"}, " ", {"nbt": "temp.unit", "storage": "switch:competitive", "interpret": true}, " à ", {"nbt": "temp.aimed.label_fr", "storage": "switch:competitive", "interpret": true}]
title @a[tag=!detached,scores={switch.lang=0}] title {"text": "VOL !", "color": "#8CF03C", "bold": true}

title @a[tag=!detached,scores={switch.lang=1}] subtitle ["", {"nbt": "temp.actor.label_en", "storage": "switch:competitive", "interpret": true}, " takes ", {"score": {"name": "#stolen", "objective": "switch.competitive"}, "color": "#FFE60A"}, " ", {"nbt": "temp.unit", "storage": "switch:competitive", "interpret": true}, " from ", {"nbt": "temp.aimed.label_en", "storage": "switch:competitive", "interpret": true}]
title @a[tag=!detached,scores={switch.lang=1}] title {"text": "THEFT!", "color": "#8CF03C", "bold": true}

