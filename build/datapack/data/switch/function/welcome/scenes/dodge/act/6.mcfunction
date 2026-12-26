
#> switch:welcome/scenes/dodge/act/6
#
# @executed	at @s
#
# @within	switch:welcome/scenes/dodge/act
#

execute if score @s switch.data matches 565..565 run playsound minecraft:block.grass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 582..582 run playsound minecraft:block.grass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 596..596 run playsound minecraft:block.grass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 635..635 run playsound minecraft:block.grass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 641..641 run playsound minecraft:block.grass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 580..584 run particle block{block_state:"minecraft:grass_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 635..641 run particle block{block_state:"minecraft:grass_block"} ~ ~0.1 ~ 0 1.5 0 1 0

