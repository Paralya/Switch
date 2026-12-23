
#> switch:competitive/stalls/papers/boost/step_0
#
# @executed	in switch:game
#
# @within	switch:competitive/stalls/papers/boost/tick
#

execute as @a[tag=!detached,scores={switch.competitive.looked_at=35}] at @s run playsound minecraft:entity.firework_rocket.launch ambient @s ~ ~ ~ 0.4 1.2
scoreboard players add #shop_boost_step switch.data 1

