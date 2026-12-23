
#> switch:competitive/reveal/label_4
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/reveal/stage_4 [ as @a[tag=!detached] ]
#

title @s times 0 60 10
execute if score @s switch.lang matches 0 run title @s actionbar ["", {"text": "Les votes divisés par 2", "color": "#B56BFF", "bold": true}]
execute if score @s switch.lang matches 1 run title @s actionbar ["", {"text": "The halved votes", "color": "#B56BFF", "bold": true}]

