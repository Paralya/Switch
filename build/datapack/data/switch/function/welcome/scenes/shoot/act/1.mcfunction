
#> switch:welcome/scenes/shoot/act/1
#
# @executed	at @s
#
# @within	switch:welcome/scenes/shoot/act
#

execute if score @s switch.data matches 137..143 run particle block{block_state:"minecraft:white_stained_glass"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 155..161 run particle block{block_state:"minecraft:white_stained_glass"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 141..141 run playsound minecraft:block.glass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 155..155 run playsound minecraft:block.glass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 162..162 run playsound minecraft:block.glass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 187..187 run playsound minecraft:block.glass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 195..195 run playsound minecraft:block.glass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 203..203 run playsound minecraft:block.glass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 212..212 run playsound minecraft:block.glass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 115 run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_0"]
execute if score @s switch.data matches 128 run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_1"]
execute if score @s switch.data matches 133 run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow"]
execute if score @s switch.data matches 135 run item replace entity @s weapon.mainhand with bow
execute if score @s switch.data matches 135 run summon arrow 10028.11745429515 133.5 -9975.03831754398 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},Motion:[0.059d,1.066d,2.804d],crit:1b,damage:0.1d,pickup:0b}
execute if score @s switch.data matches 135 run playsound minecraft:entity.arrow.shoot ambient @a[distance=..64] ~ ~ ~ 2 1.2
execute if score @s switch.data matches 143 run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_0"]
execute if score @s switch.data matches 156 run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_1"]
execute if score @s switch.data matches 161 run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow"]
execute if score @s switch.data matches 163 run item replace entity @s weapon.mainhand with bow
execute if score @s switch.data matches 163 run summon arrow 10032.378898850975 133.5 -9974.31384998295 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},Motion:[0.827d,0.491d,2.842d],crit:1b,damage:0.1d,pickup:0b}
execute if score @s switch.data matches 163 run playsound minecraft:entity.arrow.shoot ambient @a[distance=..64] ~ ~ ~ 2 1.2
execute if score @s switch.data matches 166 run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_0"]
execute if score @s switch.data matches 179 run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_1"]
execute if score @s switch.data matches 184 run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow"]
execute if score @s switch.data matches 186 run item replace entity @s weapon.mainhand with bow
execute if score @s switch.data matches 186 run summon arrow 10033.376561805631 133.5 -9974.608281029476 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},Motion:[0.655d,0.587d,2.868d],crit:1b,damage:0.1d,pickup:0b}
execute if score @s switch.data matches 186 run playsound minecraft:entity.arrow.shoot ambient @a[distance=..64] ~ ~ ~ 2 1.2

