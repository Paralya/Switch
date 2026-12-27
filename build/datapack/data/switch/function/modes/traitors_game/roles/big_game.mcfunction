
#> switch:modes/traitors_game/roles/big_game
#
# @executed	as @a[tag=!detached,sort=random] & at @s
#
# @within	switch:modes/traitors_game/roles/main
#

scoreboard players operation #next_role switch.data = #next_player_id switch.data
scoreboard players operation #next_role switch.data %= #5 switch.data
execute if score #next_role switch.data matches 0 run return run scoreboard players set #next_role switch.data 10

scoreboard players set #next_role switch.data 8
execute if score #starting_count switch.data matches 25.. if score #next_player_id switch.data matches 21 run scoreboard players set #next_role switch.data 1
execute if score #starting_count switch.data matches 25.. if score #next_player_id switch.data matches 22 run scoreboard players set #next_role switch.data 3

