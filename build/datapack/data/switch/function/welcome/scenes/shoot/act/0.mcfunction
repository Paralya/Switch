
#> switch:welcome/scenes/shoot/act/0
#
# @executed	at @s
#
# @within	switch:welcome/scenes/shoot/act
#

execute if score @s switch.data matches 9..9 run playsound minecraft:block.glass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 35..35 run playsound minecraft:block.glass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 57..57 run playsound minecraft:block.glass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 78..78 run playsound minecraft:block.glass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 81..81 run playsound minecraft:block.glass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 89..89 run playsound minecraft:block.glass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 96..96 run playsound minecraft:block.glass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 9 run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_0"]
execute if score @s switch.data matches 22 run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_1"]
execute if score @s switch.data matches 27 run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow"]
execute if score @s switch.data matches 33 run item replace entity @s weapon.mainhand with bow
execute if score @s switch.data matches 33 run summon arrow 10036.05333144651 133.62129688729428 -9974.606739829247 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},Motion:[0.137d,0.324d,2.979d],crit:1b,damage:0.1d,pickup:0b}
execute if score @s switch.data matches 33 run playsound minecraft:entity.arrow.shoot ambient @a[distance=..64] ~ ~ ~ 2 1.2
execute if score @s switch.data matches 38 run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_0"]
execute if score @s switch.data matches 51 run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_1"]
execute if score @s switch.data matches 56 run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow"]
execute if score @s switch.data matches 63 run item replace entity @s weapon.mainhand with bow
execute if score @s switch.data matches 63 run summon arrow 10037.275991610884 133.5 -9974.83829102532 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},Motion:[-0.086d,0.569d,2.944d],crit:1b,damage:0.1d,pickup:0b}
execute if score @s switch.data matches 63 run playsound minecraft:entity.arrow.shoot ambient @a[distance=..64] ~ ~ ~ 2 1.2

