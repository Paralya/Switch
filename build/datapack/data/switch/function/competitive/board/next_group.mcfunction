
#> switch:competitive/board/next_group
#
# @within	switch:competitive/board/rank
#			switch:competitive/board/next_group
#

scoreboard players set #best switch.competitive -1
scoreboard players operation #best switch.competitive > #left_1 switch.competitive
scoreboard players operation #best switch.competitive > #left_2 switch.competitive
scoreboard players operation #best switch.competitive > #left_3 switch.competitive
scoreboard players operation #best switch.competitive > #left_4 switch.competitive
scoreboard players operation #best switch.competitive > #left_5 switch.competitive
scoreboard players operation #best switch.competitive > #left_6 switch.competitive
scoreboard players operation #best switch.competitive > #left_7 switch.competitive
scoreboard players operation #best switch.competitive > #left_8 switch.competitive
scoreboard players operation #best switch.competitive > #left_9 switch.competitive
scoreboard players operation #best switch.competitive > #left_10 switch.competitive
scoreboard players operation #best switch.competitive > #left_11 switch.competitive
scoreboard players operation #best switch.competitive > #left_12 switch.competitive
scoreboard players operation #best switch.competitive > #left_13 switch.competitive
scoreboard players operation #best switch.competitive > #left_14 switch.competitive
scoreboard players operation #best switch.competitive > #left_15 switch.competitive
scoreboard players operation #best switch.competitive > #left_16 switch.competitive
scoreboard players operation #best switch.competitive > #left_17 switch.competitive
scoreboard players operation #best switch.competitive > #left_18 switch.competitive
scoreboard players operation #best switch.competitive > #left_19 switch.competitive
scoreboard players operation #best switch.competitive > #left_20 switch.competitive
scoreboard players operation #best switch.competitive > #left_21 switch.competitive
scoreboard players operation #best switch.competitive > #left_22 switch.competitive
scoreboard players operation #best switch.competitive > #left_23 switch.competitive
scoreboard players operation #best switch.competitive > #left_24 switch.competitive
execute if score #best switch.competitive matches -1 run return 0
scoreboard players set #group switch.competitive 0
execute if score #group switch.competitive matches 0 if score #left_1 switch.competitive = #best switch.competitive run scoreboard players set #group switch.competitive 1
execute if score #group switch.competitive matches 0 if score #left_2 switch.competitive = #best switch.competitive run scoreboard players set #group switch.competitive 2
execute if score #group switch.competitive matches 0 if score #left_3 switch.competitive = #best switch.competitive run scoreboard players set #group switch.competitive 3
execute if score #group switch.competitive matches 0 if score #left_4 switch.competitive = #best switch.competitive run scoreboard players set #group switch.competitive 4
execute if score #group switch.competitive matches 0 if score #left_5 switch.competitive = #best switch.competitive run scoreboard players set #group switch.competitive 5
execute if score #group switch.competitive matches 0 if score #left_6 switch.competitive = #best switch.competitive run scoreboard players set #group switch.competitive 6
execute if score #group switch.competitive matches 0 if score #left_7 switch.competitive = #best switch.competitive run scoreboard players set #group switch.competitive 7
execute if score #group switch.competitive matches 0 if score #left_8 switch.competitive = #best switch.competitive run scoreboard players set #group switch.competitive 8
execute if score #group switch.competitive matches 0 if score #left_9 switch.competitive = #best switch.competitive run scoreboard players set #group switch.competitive 9
execute if score #group switch.competitive matches 0 if score #left_10 switch.competitive = #best switch.competitive run scoreboard players set #group switch.competitive 10
execute if score #group switch.competitive matches 0 if score #left_11 switch.competitive = #best switch.competitive run scoreboard players set #group switch.competitive 11
execute if score #group switch.competitive matches 0 if score #left_12 switch.competitive = #best switch.competitive run scoreboard players set #group switch.competitive 12
execute if score #group switch.competitive matches 0 if score #left_13 switch.competitive = #best switch.competitive run scoreboard players set #group switch.competitive 13
execute if score #group switch.competitive matches 0 if score #left_14 switch.competitive = #best switch.competitive run scoreboard players set #group switch.competitive 14
execute if score #group switch.competitive matches 0 if score #left_15 switch.competitive = #best switch.competitive run scoreboard players set #group switch.competitive 15
execute if score #group switch.competitive matches 0 if score #left_16 switch.competitive = #best switch.competitive run scoreboard players set #group switch.competitive 16
execute if score #group switch.competitive matches 0 if score #left_17 switch.competitive = #best switch.competitive run scoreboard players set #group switch.competitive 17
execute if score #group switch.competitive matches 0 if score #left_18 switch.competitive = #best switch.competitive run scoreboard players set #group switch.competitive 18
execute if score #group switch.competitive matches 0 if score #left_19 switch.competitive = #best switch.competitive run scoreboard players set #group switch.competitive 19
execute if score #group switch.competitive matches 0 if score #left_20 switch.competitive = #best switch.competitive run scoreboard players set #group switch.competitive 20
execute if score #group switch.competitive matches 0 if score #left_21 switch.competitive = #best switch.competitive run scoreboard players set #group switch.competitive 21
execute if score #group switch.competitive matches 0 if score #left_22 switch.competitive = #best switch.competitive run scoreboard players set #group switch.competitive 22
execute if score #group switch.competitive matches 0 if score #left_23 switch.competitive = #best switch.competitive run scoreboard players set #group switch.competitive 23
execute if score #group switch.competitive matches 0 if score #left_24 switch.competitive = #best switch.competitive run scoreboard players set #group switch.competitive 24

# Tied groups share their place
execute if score #row switch.competitive matches 0 run scoreboard players operation #leader switch.competitive = #best switch.competitive
scoreboard players add #row switch.competitive 1
execute unless score #best switch.competitive = #previous switch.competitive run scoreboard players operation #place switch.competitive = #row switch.competitive
scoreboard players operation #previous switch.competitive = #best switch.competitive
scoreboard players operation @a[predicate=switch:competitive/same_group] switch.competitive.place = #place switch.competitive

# The leader fills their bar, and everyone's shows at least a sliver
scoreboard players operation #share switch.competitive = #best switch.competitive
scoreboard players operation #share switch.competitive *= #1000 switch.data
execute if score #leader switch.competitive matches 1.. run scoreboard players operation #share switch.competitive /= #leader switch.competitive
scoreboard players operation #share switch.competitive > #10 switch.data

data modify storage switch:competitive temp.row set value {bar:"light_blue_concrete",color:"#8FC7E8"}
execute if score #place switch.competitive matches 1 run data modify storage switch:competitive temp.row merge value {bar:"gold_block",color:"#FFD24A"}
execute if score #place switch.competitive matches 2 run data modify storage switch:competitive temp.row merge value {bar:"iron_block",color:"#D6DEE8"}
execute if score #place switch.competitive matches 3 run data modify storage switch:competitive temp.row merge value {bar:"copper_block",color:"#E08A4F"}
execute store result storage switch:competitive temp.row.group int 1 run scoreboard players get #group switch.competitive
execute store result storage switch:competitive temp.row.place int 1 run scoreboard players get #place switch.competitive
execute store result storage switch:competitive temp.row.points int 1 run scoreboard players get #best switch.competitive
execute store result storage switch:competitive temp.row.share int 1 run scoreboard players get #share switch.competitive
function switch:competitive/board/read_members with storage switch:competitive temp.row
function switch:competitive/objects/marks with storage switch:competitive temp.row
data modify storage switch:competitive temp.rows append from storage switch:competitive temp.row
execute if score #row switch.competitive matches ..23 run function switch:competitive/board/next_group

