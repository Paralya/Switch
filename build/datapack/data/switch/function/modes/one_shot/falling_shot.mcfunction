
#> switch:modes/one_shot/falling_shot
#
# @executed	as the player & at current position
#
# @within	advancement switch:one_shot/falling_shot
#

advancement revoke @s only switch:one_shot/falling_shot
execute unless score #test_mode switch.data matches 1 if score #engine_state switch.data matches 3 if data storage switch:main {current_game:"one_shot"} run advancement grant @s only switch:visible/99

