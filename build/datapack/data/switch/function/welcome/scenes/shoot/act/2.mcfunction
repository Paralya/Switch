
#> switch:welcome/scenes/shoot/act/2
#
# @executed	at @s
#
# @within	switch:welcome/scenes/shoot/act
#

execute if score @s switch.data matches 249..249 run playsound minecraft:block.glass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 271..271 run playsound minecraft:block.glass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 291..291 run playsound minecraft:block.glass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 321..321 run playsound minecraft:block.glass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 229 run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_0"]
execute if score @s switch.data matches 242 run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_1"]
execute if score @s switch.data matches 247 run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow"]
execute if score @s switch.data matches 243 run item replace entity @s weapon.mainhand with bow
execute if score @s switch.data matches 243 run summon arrow 10042.391524134882 133.5 -9974.870663928827 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},Motion:[0.625d,0.505d,2.890d],crit:1b,damage:0.1d,pickup:0b}
execute if score @s switch.data matches 243 run playsound minecraft:entity.arrow.shoot ambient @a[distance=..64] ~ ~ ~ 2 1.2
execute if score @s switch.data matches 250 run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_0"]
execute if score @s switch.data matches 263 run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_1"]
execute if score @s switch.data matches 268 run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow"]
execute if score @s switch.data matches 272 run item replace entity @s weapon.mainhand with bow
execute if score @s switch.data matches 272 run summon arrow 10040.568119855641 133.5 -9975.485184753186 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},Motion:[-0.957d,-0.266d,2.831d],crit:1b,damage:0.1d,pickup:0b}
execute if score @s switch.data matches 272 run playsound minecraft:entity.arrow.shoot ambient @a[distance=..64] ~ ~ ~ 2 1.2

