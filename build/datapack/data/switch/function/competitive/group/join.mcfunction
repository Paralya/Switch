
#> switch:competitive/group/join
#
# @executed	as @a[tag=switch.competitive.moved] & at @s
#
# @within	switch:competitive/group/move
#			switch:competitive/group/draw_if_alone
#			switch:competitive/group/draw
#			switch:competitive/group/join_lone
#

scoreboard players operation @s switch.competitive.group = #group switch.competitive
scoreboard players add @s switch.competitive.points 0
function switch:competitive/name
execute store result storage switch:competitive temp.id int 1 run scoreboard players get @s switch.id
execute store result storage switch:competitive temp.group int 1 run scoreboard players get #group switch.competitive
function switch:competitive/group/add_member with storage switch:competitive temp

