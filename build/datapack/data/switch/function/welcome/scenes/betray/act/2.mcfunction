
#> switch:welcome/scenes/betray/act/2
#
# @executed	at @s
#
# @within	switch:welcome/scenes/betray/act
#

execute if score @s switch.data matches 248..248 run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 260..260 run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 274..274 run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 284..284 run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 248..248 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 260..260 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 274..274 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 284..284 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 294..294 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3

