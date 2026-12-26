
#> switch:welcome/scenes/shoot/act/3
#
# @executed	at @s
#
# @within	switch:welcome/scenes/shoot/act
#

execute if score @s switch.data matches 343..356 run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 367..378 run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 405..407 run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 436..436 run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 350..350 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 356..356 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 367..367 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 372..372 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 378..378 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 393..393 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 436..436 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 441..441 run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 388..388 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 398..398 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 402..402 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 443..443 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 391..391 run data modify entity @s pose set value "standing"
execute if score @s switch.data matches 400..400 run data modify entity @s pose set value "standing"
execute if score @s switch.data matches 404..404 run data modify entity @s pose set value "standing"
execute if score @s switch.data matches 446..446 run data modify entity @s pose set value "standing"
execute if score @s switch.data matches 410 run playsound minecraft:entity.player.hurt ambient @a[distance=..64] ~ ~ ~ 0.6
execute if score @s switch.data matches 410 run playsound minecraft:entity.arrow.hit_player ambient @a[distance=..64] ~ ~ ~ 0.3 0.5
execute if score @s switch.data matches 436 run particle block{block_state:"minecraft:blue_ice"} ~ ~ ~ 0 0 0 0.15 140 force @a[distance=..64]
execute if score @s switch.data matches 436 run playsound minecraft:entity.player.big_fall ambient @a[distance=..64] ~ ~ ~ 0.7
execute if score @s switch.data matches 436 run playsound minecraft:block.glass.fall ambient @a[distance=..64] ~ ~ ~ 0.8 0.75
execute if score @s switch.data matches 436 run damage @s 1

