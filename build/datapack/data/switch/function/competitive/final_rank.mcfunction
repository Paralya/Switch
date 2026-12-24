
#> switch:competitive/final_rank
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/final_title
#

execute store result storage switch:competitive temp.group int 1 run scoreboard players get @s switch.competitive.group
function switch:competitive/points/read_total with storage switch:competitive temp
data modify storage switch:competitive temp.unit set value "points"
execute if score #my_total switch.competitive matches ..1 run data modify storage switch:competitive temp.unit set value "point"
data modify storage switch:competitive temp.nth set value "ème"
execute if score @s switch.competitive.place matches 1 run data modify storage switch:competitive temp.nth set value "er"
tellraw @s[scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Votre groupe finit ", {"score": {"name": "@s", "objective": "switch.competitive.place"}, "color": "#FFA600"}, {"nbt": "temp.nth", "storage": "switch:competitive", "interpret": true, "color": "#FFA600"}, " avec ", {"score": {"name": "#my_total", "objective": "switch.competitive"}, "color": "#FFE60A"}, " ", {"nbt": "temp.unit", "storage": "switch:competitive", "interpret": true}]
tellraw @s[scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Your group finishes ", {"text": "#", "color": "#FFA600"}, {"score": {"name": "@s", "objective": "switch.competitive.place"}, "color": "#FFA600"}, " with ", {"score": {"name": "#my_total", "objective": "switch.competitive"}, "color": "#FFE60A"}, " ", {"nbt": "temp.unit", "storage": "switch:competitive", "interpret": true}]
function switch:competitive/details/tell with storage switch:competitive temp

