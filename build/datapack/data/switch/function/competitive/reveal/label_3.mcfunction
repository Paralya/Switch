
#> switch:competitive/reveal/label_3
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/reveal/stage_3 [ as @a[tag=!detached] ]
#

title @s times 0 60 10
execute if score @s switch.lang matches 0 run title @s actionbar ["", {"text": "Les votes doublés", "color": "#FF9A3C", "bold": true}]
execute if score @s switch.lang matches 1 run title @s actionbar ["", {"text": "The doubled votes", "color": "#FF9A3C", "bold": true}]

