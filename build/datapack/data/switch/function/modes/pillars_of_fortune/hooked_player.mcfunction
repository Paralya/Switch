
#> switch:modes/pillars_of_fortune/hooked_player
#
# @executed	as the player & at current position
#
# @within	advancement switch:pillars_of_fortune/hooked_player
#

advancement revoke @s only switch:pillars_of_fortune/hooked_player
execute unless score #test_mode switch.data matches 1 if score #engine_state switch.data matches 3 if data storage switch:main {current_game:"pillars_of_fortune"} if entity @s[tag=!detached,gamemode=survival] run advancement grant @s only switch:visible/110

