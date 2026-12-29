
#> switch:modes/fish_fight/fish_kill
#
# @executed	as the player & at current position
#
# @within	advancement switch:fish_fight/fish_kill
#

advancement revoke @s only switch:fish_fight/fish_kill
execute unless score #test_mode switch.data matches 1 if score #engine_state switch.data matches 3 if data storage switch:main {current_game:"fish_fight"} run advancement grant @s only switch:visible/96

