
#> switch:competitive/ceremony/subtitle/say_place_0_3
#
# @executed	as @a[tag=switch.competitive.viewer]
#
# @within	switch:competitive/ceremony/subtitle/place_0 [ as @a[tag=switch.competitive.viewer] ]
#

execute if score @s switch.lang matches 0 run title @s actionbar [{"text": "", "font": "switch:subtitle"}, "3ème place : ", {"nbt": "podium[0].members[].name", "storage": "switch:competitive", "interpret": true, "separator": ", ", "color": "#FFA600"}, " (", {"nbt": "podium[0].points", "storage": "switch:competitive"}, " points)"]
execute if score @s switch.lang matches 1 run title @s actionbar [{"text": "", "font": "switch:subtitle"}, "3rd place: ", {"nbt": "podium[0].members[].name", "storage": "switch:competitive", "interpret": true, "separator": ", ", "color": "#FFA600"}, " (", {"nbt": "podium[0].points", "storage": "switch:competitive"}, " points)"]

