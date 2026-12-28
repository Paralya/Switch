
#> switch:modes/pillars_of_fortune/wither
#
# @executed	as the player & at current position
#
# @within	advancement switch:pillars_of_fortune/wither
#

advancement revoke @s only switch:pillars_of_fortune/wither
execute unless score #test_mode switch.data matches 1 if data storage switch:main {current_game:"pillars_of_fortune"} if score @s switch.temp.deaths matches 1.. run advancement grant @s only switch:visible/89

