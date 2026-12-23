
#> switch:competitive/palace/settle
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/open
#			switch:competitive/engine_start
#			switch:competitive/intermission
#

execute in switch:game run forceload add -16 -2048 15 -1985
execute in switch:game run forceload add 16 -2016 63 -1985
execute in switch:game run forceload add -48 -2016 -17 -1985
time of switch:game set 18000
execute in switch:game run gamerule minecraft:pvp false
execute in switch:game run gamerule minecraft:fall_damage false
execute in switch:game run gamerule minecraft:random_tick_speed 0
execute in switch:game run gamerule minecraft:send_command_feedback false

