
#> switch:modes/thunder_spear/arrow_kill
#
# @executed	as the player & at current position
#
# @within	advancement switch:thunder_spear/arrow_kill
#

advancement revoke @s only switch:thunder_spear/arrow_kill
execute unless score #test_mode switch.data matches 1 if score #engine_state switch.data matches 3 if data storage switch:main {current_game:"thunder_spear"} run advancement grant @s only switch:visible/92

