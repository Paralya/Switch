
#> switch:modes/one_shot/killed_player
#
# @executed	as the player & at current position
#
# @within	advancement switch:one_shot/killed_player
#

advancement revoke @s only switch:one_shot/killed_player
execute if score @s switch.temp.since_death matches ..20 unless score #test_mode switch.data matches 1 if score #engine_state switch.data matches 3 if data storage switch:main {current_game:"one_shot"} run advancement grant @s only switch:visible/101

