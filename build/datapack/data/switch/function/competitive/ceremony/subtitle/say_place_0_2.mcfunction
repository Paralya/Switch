
#> switch:competitive/ceremony/subtitle/say_place_0_2
#
# @executed	as @a[tag=switch.competitive.viewer]
#
# @within	switch:competitive/ceremony/subtitle/place_0 [ as @a[tag=switch.competitive.viewer] ]
#

execute if score @s switch.lang matches 0 run title @s actionbar [{"text": "", "font": "switch:subtitle"}, "2ème place : ", {"nbt": "podium[0].members[].name", "storage": "switch:competitive", "interpret": true, "separator": ", ", "color": "#FFA600"}, " (", {"nbt": "podium[0].points", "storage": "switch:competitive"}, " points)"]
execute if score @s switch.lang matches 1 run title @s actionbar [{"text": "", "font": "switch:subtitle"}, "2nd place: ", {"nbt": "podium[0].members[].name", "storage": "switch:competitive", "interpret": true, "separator": ", ", "color": "#FFA600"}, " (", {"nbt": "podium[0].points", "storage": "switch:competitive"}, " points)"]

