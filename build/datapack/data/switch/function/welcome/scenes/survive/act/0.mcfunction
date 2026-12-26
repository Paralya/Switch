
#> switch:welcome/scenes/survive/act/0
#
# @executed	at @s
#
# @within	switch:welcome/scenes/survive/act
#

execute if score @s switch.data matches 39..39 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 66..66 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 72..72 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 80..80 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 92..92 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 105..105 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 110..110 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 116..116 run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 66..74 run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 92..93 run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 105..116 run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 18 run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_0"]
execute if score @s switch.data matches 31 run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_1"]
execute if score @s switch.data matches 36 run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow"]
execute if score @s switch.data matches 38 run item replace entity @s weapon.mainhand with bow
execute if score @s switch.data matches 38 run summon arrow 6060.092872702439 121.5 10061.080025975478 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},Motion:[-0.540d,-0.162d,2.947d],crit:1b,damage:0.1d,pickup:0b}
execute if score @s switch.data matches 38 run playsound minecraft:entity.arrow.shoot ambient @a[distance=..64] ~ ~ ~ 0.6
execute if score @s switch.data matches 44 run item replace entity @s weapon.mainhand with diamond_sword
execute if score @s switch.data matches 51 run swing @s mainhand whack 6
execute if score @s switch.data matches 54 run swing @s mainhand whack 6
execute if score @s switch.data matches 61 run swing @s mainhand whack 6
execute if score @s switch.data matches 64 run swing @s mainhand whack 6
execute if score @s switch.data matches 54 run playsound minecraft:entity.player.attack.strong ambient @a[distance=..64] ~ ~ ~ 1
execute if score @s switch.data matches 64 run playsound minecraft:entity.player.attack.strong ambient @a[distance=..64] ~ ~ ~ 1
execute if score @s switch.data matches 59 run damage @s 1
execute if score @s switch.data matches 59 run particle block{block_state:"redstone_wire"} ~ ~1 ~ 0.35 0.5 0.35 0 100 force @a[distance=..64]
execute if score @s switch.data matches 59 run playsound minecraft:entity.player.hurt ambient @a[distance=..64] ~ ~ ~ 1
execute if score @s switch.data matches 82 run damage @s 1
execute if score @s switch.data matches 82 run particle block{block_state:"redstone_wire"} ~ ~1 ~ 0.35 0.5 0.35 0 100 force @a[distance=..64]
execute if score @s switch.data matches 82 run playsound minecraft:entity.player.hurt ambient @a[distance=..64] ~ ~ ~ 1

