
#> switch:modes/race/turn/hold_speed
#
# @executed	as the player & at current position
#
# @within	advancement switch:race/hold_speed
#

advancement revoke @s only switch:race/hold_speed
execute unless predicate switch:has_vehicle run return run scoreboard players reset @s switch.competitive.boat_given_x
scoreboard players operation #given switch.competitive = @s switch.competitive.boat_given_x
execute on vehicle store result entity @s Motion[0] double 0.001 run scoreboard players get #given switch.competitive
scoreboard players operation #given switch.competitive = @s switch.competitive.boat_given_z
execute on vehicle store result entity @s Motion[2] double 0.001 run scoreboard players get #given switch.competitive

