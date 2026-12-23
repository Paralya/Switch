
#> switch:competitive/stalls/papers/double/step_0
#
# @executed	in switch:game
#
# @within	switch:competitive/stalls/papers/double/tick
#

execute as @a[tag=!detached,scores={switch.competitive.looked_at=33}] at @s run playsound minecraft:item.book.page_turn ambient @s ~ ~ ~ 0.5 1.3
scoreboard players add #shop_double_step switch.data 1

