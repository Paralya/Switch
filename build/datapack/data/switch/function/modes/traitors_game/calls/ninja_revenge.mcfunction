
#> switch:modes/traitors_game/calls/ninja_revenge
#
# @executed	as the player & at current position
#
# @within	advancement switch:traitors_game/ninja_revenge
#

advancement revoke @s only switch:traitors_game/ninja_revenge
execute unless data storage switch:main {current_game:"traitors_game"} run return fail
execute unless score #engine_state switch.data matches 3 run return fail
execute unless score @s switch.temp.role matches 3..4 run return fail

# The victim must be the one who killed this ninja, not another one
scoreboard players set #revenge switch.data 0
scoreboard players operation #player_id switch.id = @s switch.temp.killer
execute as @a[tag=!detached,nbt={Health:0f,DeathTime:0s}] if score @s switch.id = #player_id switch.id run scoreboard players set #revenge switch.data 1
execute unless score #test_mode switch.data matches 1 if score #revenge switch.data matches 1 run advancement grant @s only switch:visible/41

