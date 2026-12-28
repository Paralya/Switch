
#> switch:maps/survival/de_a_coudre_1/regeneration_on_marker
#
# @within	switch:maps/survival/de_a_coudre_1/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_de_a_coudre_1_y switch.data

execute if score #rg_de_a_coudre_1_mod switch.data matches 0 at @s in switch:game run particle cloud 4006 ~0.5 -5976 6 0 12 0 250 force
execute if score #rg_de_a_coudre_1_mod switch.data matches 0 at @s run clone from minecraft:overworld 4000 ~ -6000 4013 ~ -5951 to switch:game 4000 ~0 -6000 strict replace force

execute if score #rg_de_a_coudre_1_mod switch.data matches 1 at @s in switch:game run particle cloud 4020 ~0.5 -5976 6 0 12 0 250 force
execute if score #rg_de_a_coudre_1_mod switch.data matches 1 at @s run clone from minecraft:overworld 4014 ~ -6000 4027 ~ -5951 to switch:game 4014 ~0 -6000 strict replace force

execute if score #rg_de_a_coudre_1_mod switch.data matches 2 at @s in switch:game run particle cloud 4034 ~0.5 -5976 6 0 12 0 250 force
execute if score #rg_de_a_coudre_1_mod switch.data matches 2 at @s run clone from minecraft:overworld 4028 ~ -6000 4041 ~ -5951 to switch:game 4028 ~0 -6000 strict replace force

execute if score #rg_de_a_coudre_1_mod switch.data matches 3 at @s in switch:game run particle cloud 4048 ~0.5 -5976 6 0 12 0 250 force
execute if score #rg_de_a_coudre_1_mod switch.data matches 3 at @s run clone from minecraft:overworld 4042 ~ -6000 4054 ~ -5951 to switch:game 4042 ~0 -6000 strict replace force

execute if score #rg_de_a_coudre_1_mod switch.data matches 4 at @s in switch:game run particle cloud 4061 ~0.5 -5976 6 0 12 0 250 force
execute if score #rg_de_a_coudre_1_mod switch.data matches 4 at @s run clone from minecraft:overworld 4055 ~ -6000 4068 ~ -5951 to switch:game 4055 ~0 -6000 strict replace force

execute if score #rg_de_a_coudre_1_mod switch.data matches 5 at @s in switch:game run particle cloud 4076 ~0.5 -5976 7 0 12 0 250 force
execute if score #rg_de_a_coudre_1_mod switch.data matches 5 at @s run clone from minecraft:overworld 4069 ~ -6000 4083 ~ -5951 to switch:game 4069 ~0 -6000 strict replace force

scoreboard players add #rg_de_a_coudre_1_mod switch.data 1
execute if score #rg_de_a_coudre_1_mod switch.data matches 6 in switch:game run kill @e[type=item,x=4041,y=100,z=-5975,distance=..1000]
execute if score #rg_de_a_coudre_1_mod switch.data matches 6 run scoreboard players add #rg_de_a_coudre_1_y switch.data 1
execute if score #rg_de_a_coudre_1_mod switch.data matches 6 run scoreboard players set #rg_de_a_coudre_1_mod switch.data 0

kill @s

