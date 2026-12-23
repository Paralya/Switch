
#> switch:competitive/reveal/label_2
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/reveal/stage_2 [ as @a[tag=!detached] ]
#

title @s times 0 60 10
execute if score @s switch.lang matches 0 run title @s actionbar ["", {"text": "Les votes négatifs", "color": "#FF4D5E", "bold": true}]
execute if score @s switch.lang matches 1 run title @s actionbar ["", {"text": "The negative votes", "color": "#FF4D5E", "bold": true}]

