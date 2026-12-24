
#> switch:modes/race/turn/roll
#
# @executed	as @e[tag=shopping_kart.forced_acceleration]
#
# @within	switch:modes/race/turn/tick [ as @e[tag=shopping_kart.forced_acceleration] ]
#

scoreboard players remove @s switch.competitive.roll 1
execute on passengers if predicate shopping_kart:input/any on vehicle run scoreboard players set @s switch.competitive.roll 0
execute if score @s switch.competitive.roll matches 1.. run return 0
tag @s remove shopping_kart.forced_acceleration
tag @s remove shopping_kart.no_steering

