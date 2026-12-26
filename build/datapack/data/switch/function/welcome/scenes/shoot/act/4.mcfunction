
#> switch:welcome/scenes/shoot/act/4
#
# @executed	at @s
#
# @within	switch:welcome/scenes/shoot/act
#

execute if score @s switch.data matches 463..475 run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 486..491 run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 502..503 run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 519..527 run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 559..559 run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 470..470 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 486..487 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 502..503 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 519..519 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 526..526 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 559..559 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 513..513 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 565..565 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 515..515 run data modify entity @s pose set value "standing"
execute if score @s switch.data matches 567..567 run data modify entity @s pose set value "standing"
execute if score @s switch.data matches 533 run playsound minecraft:entity.player.hurt ambient @a[distance=..64] ~ ~ ~ 0.6
execute if score @s switch.data matches 559 run particle block{block_state:"minecraft:blue_ice"} ~ ~ ~ 0 0 0 0.15 140 force @a[distance=..64]
execute if score @s switch.data matches 559 run playsound minecraft:entity.player.big_fall ambient @a[distance=..64] ~ ~ ~ 0.7
execute if score @s switch.data matches 559 run playsound minecraft:block.glass.fall ambient @a[distance=..64] ~ ~ ~ 0.8 0.75
execute if score @s switch.data matches 559 run damage @s 1

