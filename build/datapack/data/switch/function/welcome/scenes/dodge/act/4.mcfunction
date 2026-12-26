
#> switch:welcome/scenes/dodge/act/4
#
# @executed	at @s
#
# @within	switch:welcome/scenes/dodge/act
#

execute if score @s switch.data matches 341..346 run particle block{block_state:"minecraft:grass_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 385..386 run particle block{block_state:"minecraft:grass_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 398..399 run particle block{block_state:"minecraft:grass_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 419..422 run particle block{block_state:"minecraft:grass_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 434..435 run particle block{block_state:"minecraft:grass_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 343..343 run playsound minecraft:block.grass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 386..386 run playsound minecraft:block.grass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 398..399 run playsound minecraft:block.grass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 434..435 run playsound minecraft:block.grass.step ambient @a[distance=..16] ~ ~ ~ 0.3

