
#> switch:competitive/ceremony/subtitle/say_left_0
#
# @executed	as @a[tag=switch.competitive.viewer]
#
# @within	switch:competitive/ceremony/subtitle/left_0 [ as @a[tag=switch.competitive.viewer] ]
#

execute if score @s switch.lang matches 0 run title @s actionbar [{"text": "", "font": "switch:subtitle"}, "Et les vainqueurs de la session..."]
execute if score @s switch.lang matches 1 run title @s actionbar [{"text": "", "font": "switch:subtitle"}, "And the winners of the session..."]

