
#> switch:welcome/scenes/betray/act/3
#
# @executed	at @s
#
# @within	switch:welcome/scenes/betray/act
#

execute if score @s switch.data matches 355..358 run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 363..363 run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 375..375 run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 387..387 run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 400..402 run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 363..363 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 375..375 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 387..387 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 400..400 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 402..402 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 419..419 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 425..425 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 459..459 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 422..422 run data modify entity @s pose set value "standing"
execute if score @s switch.data matches 428..428 run data modify entity @s pose set value "standing"
execute if score @s switch.data matches 462..462 run data modify entity @s pose set value "standing"

