
#> switch:competitive/stalls/papers/triple/step_23
#
# @executed	in switch:game
#
# @within	switch:competitive/stalls/papers/triple/tick
#

execute as @a[tag=!detached,scores={switch.competitive.looked_at=34}] at @s run playsound minecraft:block.decorated_pot.insert ambient @s ~ ~ ~ 0.7 1.4
scoreboard players add #shop_triple_step switch.data 1

