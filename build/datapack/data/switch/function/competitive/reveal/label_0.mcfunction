
#> switch:competitive/reveal/label_0
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/reveal/stage_0 [ as @a[tag=!detached] ]
#

title @s times 0 60 10
execute if score @s switch.lang matches 0 run title @s actionbar ["", {"text": "Les votes", "color": "#8FC7E8", "bold": true}]
execute if score @s switch.lang matches 1 run title @s actionbar ["", {"text": "The votes", "color": "#8FC7E8", "bold": true}]

