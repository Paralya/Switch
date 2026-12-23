
#> switch:competitive/reveal/label_5
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/reveal/stage_5 [ as @a[tag=!detached] ]
#

title @s times 0 60 10
execute if score @s switch.lang matches 0 run title @s actionbar ["", {"text": "Collier d'immunité joué par ", "color": "#F4E3B8", "bold": true}, {"nbt": "immunities[].label_fr", "storage": "switch:competitive", "interpret": true, "separator": ", "}]
execute if score @s switch.lang matches 1 run title @s actionbar ["", {"text": "Immunity necklace played by ", "color": "#F4E3B8", "bold": true}, {"nbt": "immunities[].label_en", "storage": "switch:competitive", "interpret": true, "separator": ", "}]

