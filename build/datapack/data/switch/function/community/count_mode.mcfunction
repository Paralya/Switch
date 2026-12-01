
#> switch:community/count_mode
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:community/game_started with storage switch:main
#
# @args		current_game (unknown)
#

$scoreboard players add #played_$(current_game) switch.community 1

