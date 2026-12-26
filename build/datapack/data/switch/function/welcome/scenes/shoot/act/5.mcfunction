
#> switch:welcome/scenes/shoot/act/5
#
# @executed	at @s
#
# @within	switch:welcome/scenes/shoot/act
#

execute if score @s switch.data matches 571..596 run particle block{block_state:"minecraft:orange_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 625..667 run particle block{block_state:"minecraft:orange_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 578..578 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 584..584 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 590..590 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 595..595 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 598..598 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 625..625 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 638..638 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 645..645 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 651..651 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 658..658 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 664..664 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 670..670 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 673..673 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 677..677 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 681..681 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 675..675 run data modify entity @s pose set value "standing"
execute if score @s switch.data matches 679..679 run data modify entity @s pose set value "standing"
execute if score @s switch.data matches 596 run playsound minecraft:entity.player.hurt ambient @a[distance=..64] ~ ~ ~ 0.6
execute if score @s switch.data matches 625 run particle block{block_state:"minecraft:blue_ice"} ~ ~ ~ 0 0 0 0.15 140 force @a[distance=..64]
execute if score @s switch.data matches 625 run playsound minecraft:entity.player.big_fall ambient @a[distance=..64] ~ ~ ~ 0.7
execute if score @s switch.data matches 625 run playsound minecraft:block.glass.fall ambient @a[distance=..64] ~ ~ ~ 0.8 0.75
execute if score @s switch.data matches 625 run damage @s 1

