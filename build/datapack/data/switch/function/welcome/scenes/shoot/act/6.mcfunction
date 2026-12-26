
#> switch:welcome/scenes/shoot/act/6
#
# @executed	at @s
#
# @within	switch:welcome/scenes/shoot/act
#

execute if score @s switch.data matches 702..713 run particle block{block_state:"minecraft:green_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 724..725 run particle block{block_state:"minecraft:green_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 737..757 run particle block{block_state:"minecraft:green_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 709..709 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 724..725 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 737..737 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 742..742 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 748..748 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 754..754 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 764..764 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 758..758 run data modify entity @s pose set value "crouching"

