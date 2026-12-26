
#> switch:welcome/scenes/betray/act/1
#
# @executed	at @s
#
# @within	switch:welcome/scenes/betray/act
#

execute if score @s switch.data matches 119..123 run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 135..135 run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 148..148 run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 172..172 run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 135..135 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 148..148 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 160..160 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 172..172 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 182..182 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3

