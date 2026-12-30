
#> switch:modes/mlg_a_coudre/next_player_teleport
#
# @executed	as @a[scores={switch.temp.lives=1..}]
#
# @within	switch:modes/mlg_a_coudre/next_player [ as @a[scores={switch.temp.lives=1..}] ]
#			switch:modes/mlg_a_coudre/start [ as @a[tag=!detached] ]
#

scoreboard players set #success switch.data 1

gamemode adventure @s
function switch:cosmetics/hats/clear_inventory
item replace entity @s hotbar.0 with water_bucket[can_place_on={blocks:["blue_concrete"]}]

scoreboard players set #remaining_time switch.data 15
execute if data storage switch:main {map:"mlg_a_coudre_1"} run tp @s 6026 206 -1955 90 0

