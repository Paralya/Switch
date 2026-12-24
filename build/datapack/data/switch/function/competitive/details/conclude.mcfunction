
#> switch:competitive/details/conclude
#
# @executed	as @e[type=text_display,tag=switch.details.number]
#
# @within	switch:competitive/details/part_5 [ as @e[type=text_display,tag=switch.details.number] ]
#

execute store result storage switch:competitive temp.group int 1 run scoreboard players get @s switch.competitive.group
function switch:competitive/details/read_color with storage switch:competitive temp
function switch:competitive/details/write_total with storage switch:competitive temp

