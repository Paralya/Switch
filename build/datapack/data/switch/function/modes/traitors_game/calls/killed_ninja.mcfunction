
#> switch:modes/traitors_game/calls/killed_ninja
#
# @executed	as the player & at current position
#
# @within	advancement switch:traitors_game/killed_ninja
#

advancement revoke @s only switch:traitors_game/killed_ninja
execute unless data storage switch:main {current_game:"traitors_game"} run return fail
execute unless score #engine_state switch.data matches 3 run return fail
scoreboard players add @s switch.temp.killed_ninja 1

# The ninja who just died remembers who killed them
scoreboard players operation #player_id switch.id = @s switch.id
scoreboard players set #same_ninja switch.data 0
execute as @a[tag=!detached,nbt={Health:0f,DeathTime:0s}] if score @s switch.temp.killer = #player_id switch.id run scoreboard players set #same_ninja switch.data 1
execute as @a[tag=!detached,nbt={Health:0f,DeathTime:0s}] run scoreboard players operation @s switch.temp.killer = #player_id switch.id
execute unless score #test_mode switch.data matches 1 if score #same_ninja switch.data matches 1 run advancement grant @s only switch:visible/32

