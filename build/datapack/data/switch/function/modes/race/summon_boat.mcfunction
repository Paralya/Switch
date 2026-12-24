
#> switch:modes/race/summon_boat
#
# @executed	at @s
#
# @within	switch:modes/race/turn/take_over [ at @s ]
#			switch:modes/race/give_items [ as @a[tag=!...] & at @s ]
#

execute if score @s switch.race.boat matches ..0 run summon bamboo_chest_raft ~ ~ ~ {Tags:["switch.vehicle"]}
execute if score @s switch.race.boat matches 1 run summon oak_chest_boat ~ ~ ~ {Tags:["switch.vehicle"]}
execute if score @s switch.race.boat matches 2 run summon spruce_chest_boat ~ ~ ~ {Tags:["switch.vehicle"]}
execute if score @s switch.race.boat matches 3 run summon birch_chest_boat ~ ~ ~ {Tags:["switch.vehicle"]}
execute if score @s switch.race.boat matches 4 run summon jungle_chest_boat ~ ~ ~ {Tags:["switch.vehicle"]}
execute if score @s switch.race.boat matches 5 run summon acacia_chest_boat ~ ~ ~ {Tags:["switch.vehicle"]}
execute if score @s switch.race.boat matches 6 run summon dark_oak_chest_boat ~ ~ ~ {Tags:["switch.vehicle"]}
execute if score @s switch.race.boat matches 7 run summon mangrove_chest_boat ~ ~ ~ {Tags:["switch.vehicle"]}
execute if score @s switch.race.boat matches 8 run summon cherry_chest_boat ~ ~ ~ {Tags:["switch.vehicle"]}
execute if score @s switch.race.boat matches 9 run summon pale_oak_chest_boat ~ ~ ~ {Tags:["switch.vehicle"]}

