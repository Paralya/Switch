
#> switch:welcome/scenes/dodge/act/0
#
# @executed	at @s
#
# @within	switch:welcome/scenes/dodge/act
#

execute if score @s switch.data matches 1..7 run particle block{block_state:"minecraft:grass_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 21..23 run particle block{block_state:"minecraft:grass_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 33..37 run particle block{block_state:"minecraft:grass_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 96..97 run particle block{block_state:"minecraft:grass_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 109..112 run particle block{block_state:"minecraft:grass_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 8..8 run playsound minecraft:block.grass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 23..23 run playsound minecraft:block.grass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 49..49 run playsound minecraft:block.grass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 51..51 run playsound minecraft:block.grass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 90..90 run playsound minecraft:block.grass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 109..109 run playsound minecraft:block.grass.step ambient @a[distance=..16] ~ ~ ~ 0.3

