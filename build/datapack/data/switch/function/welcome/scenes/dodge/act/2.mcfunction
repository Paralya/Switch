
#> switch:welcome/scenes/dodge/act/2
#
# @executed	at @s
#
# @within	switch:welcome/scenes/dodge/act
#

execute if score @s switch.data matches 180..183 run particle block{block_state:"minecraft:grass_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 204..214 run particle block{block_state:"minecraft:grass_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 187..187 run playsound minecraft:block.grass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 205..205 run playsound minecraft:block.grass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 212..212 run playsound minecraft:block.grass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 226..226 run playsound minecraft:block.grass.step ambient @a[distance=..16] ~ ~ ~ 0.3

