
#> switch:competitive/stalls/papers/double/step_15
#
# @executed	in switch:game
#
# @within	switch:competitive/stalls/papers/double/tick
#

execute as @a[tag=!detached,scores={switch.competitive.looked_at=33}] at @s run playsound minecraft:block.decorated_pot.insert ambient @s ~ ~ ~ 0.7 1.2
scoreboard players add #shop_double_step switch.data 1

