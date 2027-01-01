
#> switch:modes/sus_ouistiti/sword_kill
#
# @executed	as the player & at current position
#
# @within	advancement switch:sus_ouistiti/sword_kill
#

advancement revoke @s only switch:sus_ouistiti/sword_kill
execute unless score #test_mode switch.data matches 1 if score #engine_state switch.data matches 3 if data storage switch:main {current_game:"sus_ouistiti"} run advancement grant @s only switch:visible/108

