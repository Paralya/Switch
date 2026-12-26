
#> switch:welcome/scenes/survive/act/3
#
# @executed	at @s
#
# @within	switch:welcome/scenes/survive/act
#

execute if score @s switch.data matches 355 run item replace entity @s weapon.mainhand with air
execute if score @s switch.data matches 355 run item replace entity @s armor.chest with rotten_flesh[equippable={slot:"chest",asset_id:"switch:zombie_armor"}]
execute if score @s switch.data matches 355 run item replace entity @s armor.legs with rotten_flesh[equippable={slot:"legs",asset_id:"switch:zombie_armor"}]
execute if score @s switch.data matches 355 run item replace entity @s armor.feet with rotten_flesh[equippable={slot:"feet",asset_id:"switch:zombie_armor"}]
execute if score @s switch.data matches 372..384 run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 396..396 run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 404..406 run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 433..447 run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 469..470 run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 378..378 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 383..383 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 396..396 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 399..399 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 418..418 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 428..428 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 431..431 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 438..438 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 443..443 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 469..469 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 399 run swing @s mainhand whack 6
execute if score @s switch.data matches 410 run swing @s mainhand whack 6
execute if score @s switch.data matches 413 run swing @s mainhand whack 6
execute if score @s switch.data matches 416 run swing @s mainhand whack 6
execute if score @s switch.data matches 438 run swing @s mainhand whack 6
execute if score @s switch.data matches 418 run damage @s 1
execute if score @s switch.data matches 418 run particle block{block_state:"redstone_wire"} ~ ~1 ~ 0.35 0.5 0.35 0 100 force @a[distance=..64]
execute if score @s switch.data matches 418 run playsound minecraft:entity.player.hurt ambient @a[distance=..64] ~ ~ ~ 1
execute if score @s switch.data matches 457 run damage @s 1
execute if score @s switch.data matches 457 run particle block{block_state:"redstone_wire"} ~ ~1 ~ 0.35 0.5 0.35 0 100 force @a[distance=..64]
execute if score @s switch.data matches 457 run playsound minecraft:entity.arrow.hit ambient @a[distance=..64] ~ ~ ~ 1

