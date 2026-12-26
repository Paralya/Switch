
#> switch:modes/shoot_da_sheep/sheep_tick
#
# @executed	as @e[type=sheep] & at @s
#
# @within	switch:modes/shoot_da_sheep/tick [ as @e[type=sheep] & at @s ]
#

# Go down until a block is found
tp @s ~ ~-0.25 ~
execute unless block ~ ~-1 ~ air run function switch:utils/safe_kill

# If the sheep is hurt, kill it and call the reward function to the player
execute if data entity @s {HurtTime:0s} run return 0
execute store result score #color switch.data run data get entity @s Color
execute on attacker run function switch:modes/shoot_da_sheep/reward
function switch:utils/safe_kill

