
#> switch:competitive/stalls/papers/halve/step_4
#
# @executed	in switch:game
#
# @within	switch:competitive/stalls/papers/halve/tick
#

execute as @a[tag=!detached,scores={switch.competitive.looked_at=36}] at @s run playsound minecraft:entity.sheep.shear ambient @s ~ ~ ~ 0.6 1.1
scoreboard players add #shop_halve_step switch.data 1

