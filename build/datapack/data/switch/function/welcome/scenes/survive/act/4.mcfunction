
#> switch:welcome/scenes/survive/act/4
#
# @executed	at @s
#
# @within	switch:welcome/scenes/survive/act
#

execute if score @s switch.data matches 511..550 run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 576..588 run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 518..518 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 524..524 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 530..530 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 535..535 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 541..541 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 547..547 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 563..563 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 581..581 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 587..587 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 553 run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_0"]
execute if score @s switch.data matches 566 run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_1"]
execute if score @s switch.data matches 571 run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow"]
execute if score @s switch.data matches 573 run item replace entity @s weapon.mainhand with bow
execute if score @s switch.data matches 573 run summon arrow 6058.068247720627 121.5 10050.475996197814 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},Motion:[0.078d,0.329d,2.981d],crit:1b,damage:0.1d,pickup:0b}
execute if score @s switch.data matches 573 run playsound minecraft:entity.arrow.shoot ambient @a[distance=..64] ~ ~ ~ 0.6

