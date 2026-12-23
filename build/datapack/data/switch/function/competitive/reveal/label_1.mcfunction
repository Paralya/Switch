
#> switch:competitive/reveal/label_1
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/reveal/stage_1 [ as @a[tag=!detached] ]
#

title @s times 0 60 10
execute if score @s switch.lang matches 0 run title @s actionbar ["", {"text": "Les votes en plus", "color": "#8CF03C", "bold": true}]
execute if score @s switch.lang matches 1 run title @s actionbar ["", {"text": "The extra votes", "color": "#8CF03C", "bold": true}]

