
#> switch:competitive/board/build
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/group/remove_by_host
#			switch:competitive/group/add_by_host
#			switch:competitive/open
#			switch:competitive/intermission
#			switch:competitive/finish
#			switch:competitive/results
#

function switch:competitive/board/clear
execute in switch:competitive run function switch:competitive/board/header
scoreboard players set @a switch.competitive.place 0
execute if score #state switch.competitive matches 1 run return 0

# Rows of storage temp.rows, from the best group down
data modify storage switch:competitive temp.rows set value []
scoreboard players operation #left_1 switch.competitive = #group_1 switch.competitive.points
scoreboard players operation #left_2 switch.competitive = #group_2 switch.competitive.points
scoreboard players operation #left_3 switch.competitive = #group_3 switch.competitive.points
scoreboard players operation #left_4 switch.competitive = #group_4 switch.competitive.points
scoreboard players operation #left_5 switch.competitive = #group_5 switch.competitive.points
scoreboard players operation #left_6 switch.competitive = #group_6 switch.competitive.points
scoreboard players operation #left_7 switch.competitive = #group_7 switch.competitive.points
scoreboard players operation #left_8 switch.competitive = #group_8 switch.competitive.points
scoreboard players operation #left_9 switch.competitive = #group_9 switch.competitive.points
scoreboard players operation #left_10 switch.competitive = #group_10 switch.competitive.points
scoreboard players operation #left_11 switch.competitive = #group_11 switch.competitive.points
scoreboard players operation #left_12 switch.competitive = #group_12 switch.competitive.points
scoreboard players operation #left_13 switch.competitive = #group_13 switch.competitive.points
scoreboard players operation #left_14 switch.competitive = #group_14 switch.competitive.points
scoreboard players operation #left_15 switch.competitive = #group_15 switch.competitive.points
scoreboard players operation #left_16 switch.competitive = #group_16 switch.competitive.points
scoreboard players operation #left_17 switch.competitive = #group_17 switch.competitive.points
scoreboard players operation #left_18 switch.competitive = #group_18 switch.competitive.points
scoreboard players operation #left_19 switch.competitive = #group_19 switch.competitive.points
scoreboard players operation #left_20 switch.competitive = #group_20 switch.competitive.points
scoreboard players operation #left_21 switch.competitive = #group_21 switch.competitive.points
scoreboard players operation #left_22 switch.competitive = #group_22 switch.competitive.points
scoreboard players operation #left_23 switch.competitive = #group_23 switch.competitive.points
scoreboard players operation #left_24 switch.competitive = #group_24 switch.competitive.points
execute unless data storage switch:competitive members[{group:1}] run scoreboard players set #left_1 switch.competitive -1
execute unless data storage switch:competitive members[{group:2}] run scoreboard players set #left_2 switch.competitive -1
execute unless data storage switch:competitive members[{group:3}] run scoreboard players set #left_3 switch.competitive -1
execute unless data storage switch:competitive members[{group:4}] run scoreboard players set #left_4 switch.competitive -1
execute unless data storage switch:competitive members[{group:5}] run scoreboard players set #left_5 switch.competitive -1
execute unless data storage switch:competitive members[{group:6}] run scoreboard players set #left_6 switch.competitive -1
execute unless data storage switch:competitive members[{group:7}] run scoreboard players set #left_7 switch.competitive -1
execute unless data storage switch:competitive members[{group:8}] run scoreboard players set #left_8 switch.competitive -1
execute unless data storage switch:competitive members[{group:9}] run scoreboard players set #left_9 switch.competitive -1
execute unless data storage switch:competitive members[{group:10}] run scoreboard players set #left_10 switch.competitive -1
execute unless data storage switch:competitive members[{group:11}] run scoreboard players set #left_11 switch.competitive -1
execute unless data storage switch:competitive members[{group:12}] run scoreboard players set #left_12 switch.competitive -1
execute unless data storage switch:competitive members[{group:13}] run scoreboard players set #left_13 switch.competitive -1
execute unless data storage switch:competitive members[{group:14}] run scoreboard players set #left_14 switch.competitive -1
execute unless data storage switch:competitive members[{group:15}] run scoreboard players set #left_15 switch.competitive -1
execute unless data storage switch:competitive members[{group:16}] run scoreboard players set #left_16 switch.competitive -1
execute unless data storage switch:competitive members[{group:17}] run scoreboard players set #left_17 switch.competitive -1
execute unless data storage switch:competitive members[{group:18}] run scoreboard players set #left_18 switch.competitive -1
execute unless data storage switch:competitive members[{group:19}] run scoreboard players set #left_19 switch.competitive -1
execute unless data storage switch:competitive members[{group:20}] run scoreboard players set #left_20 switch.competitive -1
execute unless data storage switch:competitive members[{group:21}] run scoreboard players set #left_21 switch.competitive -1
execute unless data storage switch:competitive members[{group:22}] run scoreboard players set #left_22 switch.competitive -1
execute unless data storage switch:competitive members[{group:23}] run scoreboard players set #left_23 switch.competitive -1
execute unless data storage switch:competitive members[{group:24}] run scoreboard players set #left_24 switch.competitive -1
scoreboard players set #row switch.competitive 0
scoreboard players set #previous switch.competitive -1
function switch:competitive/board/next_group
execute if score #hidden switch.competitive matches 1 run return 0

execute if score #row switch.competitive matches ..8 in switch:competitive run return run function switch:competitive/board/draw_8
execute if score #row switch.competitive matches ..16 in switch:competitive run return run function switch:competitive/board/draw_16
execute if score #row switch.competitive matches ..24 in switch:competitive run return run function switch:competitive/board/draw_24

