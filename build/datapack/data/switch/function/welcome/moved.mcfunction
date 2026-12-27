
#> switch:welcome/moved
#
# @executed	as the player & at current position
#
# @within	advancement switch:welcome/moved
#

advancement revoke @s only switch:welcome/moved
scoreboard players remove #welcome_moving switch.data 1
execute if score #welcome_moving switch.data matches 0 run gamerule minecraft:spectators_generate_chunks true

