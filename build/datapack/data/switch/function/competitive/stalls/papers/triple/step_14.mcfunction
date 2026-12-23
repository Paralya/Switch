
#> switch:competitive/stalls/papers/triple/step_14
#
# @executed	in switch:game
#
# @within	switch:competitive/stalls/papers/triple/tick
#

execute as @a[tag=!detached,scores={switch.competitive.looked_at=34}] at @s run playsound minecraft:item.book.page_turn ambient @s ~ ~ ~ 0.5 1.3
scoreboard players add #shop_triple_step switch.data 1

