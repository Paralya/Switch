
#> switch:competitive/ceremony/subtitle/say_place_1_2
#
# @executed	as @a[tag=switch.competitive.viewer]
#
# @within	switch:competitive/ceremony/subtitle/place_1 [ as @a[tag=switch.competitive.viewer] ]
#

execute if score @s switch.lang matches 0 run title @s actionbar [{"text": "", "font": "switch:subtitle"}, "2ème place : ", {"nbt": "podium[1].members[].name", "storage": "switch:competitive", "interpret": true, "separator": ", ", "color": "#FFA600"}, " (", {"nbt": "podium[1].points", "storage": "switch:competitive"}, " points)"]
execute if score @s switch.lang matches 1 run title @s actionbar [{"text": "", "font": "switch:subtitle"}, "2nd place: ", {"nbt": "podium[1].members[].name", "storage": "switch:competitive", "interpret": true, "separator": ", ", "color": "#FFA600"}, " (", {"nbt": "podium[1].points", "storage": "switch:competitive"}, " points)"]

