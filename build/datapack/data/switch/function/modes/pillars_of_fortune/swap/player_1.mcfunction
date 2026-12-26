
#> switch:modes/pillars_of_fortune/swap/player_1
#
# @executed	as @r[tag=switch.to_swap] & at @s
#
# @within	switch:modes/pillars_of_fortune/swap/main [ as @r[tag=switch.to_swap] & at @s ]
#

# Summon temporary marker to keep player's position
summon marker ~ ~ ~ {Tags:["switch.swap_marker"]}

# Add temporary tag & remove to_swap
tag @s add switch.player_1
tag @s remove switch.to_swap

# Execute function for player 2
execute as @r[tag=switch.to_swap] at @s run function switch:modes/pillars_of_fortune/swap/player_2

# Clean up, the last player of an odd number having found nobody to swap with
kill @e[type=marker,tag=switch.swap_marker]
tag @s remove switch.player_1

