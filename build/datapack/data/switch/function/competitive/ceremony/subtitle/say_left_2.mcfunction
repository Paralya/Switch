
#> switch:competitive/ceremony/subtitle/say_left_2
#
# @executed	as @a[tag=switch.competitive.viewer]
#
# @within	switch:competitive/ceremony/subtitle/left_2 [ as @a[tag=switch.competitive.viewer] ]
#

execute if score @s switch.lang matches 0 run title @s actionbar [{"text": "", "font": "switch:subtitle"}, "Le classement était gelé jusqu'à maintenant."]
execute if score @s switch.lang matches 1 run title @s actionbar [{"text": "", "font": "switch:subtitle"}, "The ranking was frozen until now."]

