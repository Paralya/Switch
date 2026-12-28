
#> switch:maps/survival/dark_forest_hills/regeneration_on_marker
#
# @within	switch:maps/survival/dark_forest_hills/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_dark_forest_hills_y switch.data

execute if score #rg_dark_forest_hills_mod switch.data matches 0 at @s in switch:game run particle cloud 2 ~0.5 6110 2 0 55 0 250 force
execute if score #rg_dark_forest_hills_mod switch.data matches 0 at @s run clone from minecraft:overworld 0 ~ 6000 5 ~ 6221 to switch:game 0 ~0 6000 strict replace force

execute if score #rg_dark_forest_hills_mod switch.data matches 1 at @s in switch:game run particle cloud 8 ~0.5 6110 2 0 55 0 250 force
execute if score #rg_dark_forest_hills_mod switch.data matches 1 at @s run clone from minecraft:overworld 6 ~ 6000 11 ~ 6221 to switch:game 6 ~0 6000 strict replace force

execute if score #rg_dark_forest_hills_mod switch.data matches 2 at @s in switch:game run particle cloud 15 ~0.5 6110 3 0 55 0 250 force
execute if score #rg_dark_forest_hills_mod switch.data matches 2 at @s run clone from minecraft:overworld 12 ~ 6000 18 ~ 6221 to switch:game 12 ~0 6000 strict replace force

execute if score #rg_dark_forest_hills_mod switch.data matches 3 at @s in switch:game run particle cloud 21 ~0.5 6110 2 0 55 0 250 force
execute if score #rg_dark_forest_hills_mod switch.data matches 3 at @s run clone from minecraft:overworld 19 ~ 6000 24 ~ 6221 to switch:game 19 ~0 6000 strict replace force

execute if score #rg_dark_forest_hills_mod switch.data matches 4 at @s in switch:game run particle cloud 27 ~0.5 6110 2 0 55 0 250 force
execute if score #rg_dark_forest_hills_mod switch.data matches 4 at @s run clone from minecraft:overworld 25 ~ 6000 30 ~ 6221 to switch:game 25 ~0 6000 strict replace force

execute if score #rg_dark_forest_hills_mod switch.data matches 5 at @s in switch:game run particle cloud 33 ~0.5 6110 2 0 55 0 250 force
execute if score #rg_dark_forest_hills_mod switch.data matches 5 at @s run clone from minecraft:overworld 31 ~ 6000 36 ~ 6221 to switch:game 31 ~0 6000 strict replace force

execute if score #rg_dark_forest_hills_mod switch.data matches 6 at @s in switch:game run particle cloud 40 ~0.5 6110 3 0 55 0 250 force
execute if score #rg_dark_forest_hills_mod switch.data matches 6 at @s run clone from minecraft:overworld 37 ~ 6000 43 ~ 6221 to switch:game 37 ~0 6000 strict replace force

execute if score #rg_dark_forest_hills_mod switch.data matches 7 at @s in switch:game run particle cloud 46 ~0.5 6110 2 0 55 0 250 force
execute if score #rg_dark_forest_hills_mod switch.data matches 7 at @s run clone from minecraft:overworld 44 ~ 6000 49 ~ 6221 to switch:game 44 ~0 6000 strict replace force

execute if score #rg_dark_forest_hills_mod switch.data matches 8 at @s in switch:game run particle cloud 52 ~0.5 6110 2 0 55 0 250 force
execute if score #rg_dark_forest_hills_mod switch.data matches 8 at @s run clone from minecraft:overworld 50 ~ 6000 55 ~ 6221 to switch:game 50 ~0 6000 strict replace force

execute if score #rg_dark_forest_hills_mod switch.data matches 9 at @s in switch:game run particle cloud 58 ~0.5 6110 2 0 55 0 250 force
execute if score #rg_dark_forest_hills_mod switch.data matches 9 at @s run clone from minecraft:overworld 56 ~ 6000 61 ~ 6221 to switch:game 56 ~0 6000 strict replace force

execute if score #rg_dark_forest_hills_mod switch.data matches 10 at @s in switch:game run particle cloud 64 ~0.5 6110 2 0 55 0 250 force
execute if score #rg_dark_forest_hills_mod switch.data matches 10 at @s run clone from minecraft:overworld 62 ~ 6000 67 ~ 6221 to switch:game 62 ~0 6000 strict replace force

execute if score #rg_dark_forest_hills_mod switch.data matches 11 at @s in switch:game run particle cloud 71 ~0.5 6110 3 0 55 0 250 force
execute if score #rg_dark_forest_hills_mod switch.data matches 11 at @s run clone from minecraft:overworld 68 ~ 6000 74 ~ 6221 to switch:game 68 ~0 6000 strict replace force

execute if score #rg_dark_forest_hills_mod switch.data matches 12 at @s in switch:game run particle cloud 77 ~0.5 6110 2 0 55 0 250 force
execute if score #rg_dark_forest_hills_mod switch.data matches 12 at @s run clone from minecraft:overworld 75 ~ 6000 80 ~ 6221 to switch:game 75 ~0 6000 strict replace force

execute if score #rg_dark_forest_hills_mod switch.data matches 13 at @s in switch:game run particle cloud 83 ~0.5 6110 2 0 55 0 250 force
execute if score #rg_dark_forest_hills_mod switch.data matches 13 at @s run clone from minecraft:overworld 81 ~ 6000 86 ~ 6221 to switch:game 81 ~0 6000 strict replace force

execute if score #rg_dark_forest_hills_mod switch.data matches 14 at @s in switch:game run particle cloud 89 ~0.5 6110 2 0 55 0 250 force
execute if score #rg_dark_forest_hills_mod switch.data matches 14 at @s run clone from minecraft:overworld 87 ~ 6000 92 ~ 6221 to switch:game 87 ~0 6000 strict replace force

execute if score #rg_dark_forest_hills_mod switch.data matches 15 at @s in switch:game run particle cloud 95 ~0.5 6110 2 0 55 0 250 force
execute if score #rg_dark_forest_hills_mod switch.data matches 15 at @s run clone from minecraft:overworld 93 ~ 6000 98 ~ 6221 to switch:game 93 ~0 6000 strict replace force

execute if score #rg_dark_forest_hills_mod switch.data matches 16 at @s in switch:game run particle cloud 102 ~0.5 6110 3 0 55 0 250 force
execute if score #rg_dark_forest_hills_mod switch.data matches 16 at @s run clone from minecraft:overworld 99 ~ 6000 105 ~ 6221 to switch:game 99 ~0 6000 strict replace force

execute if score #rg_dark_forest_hills_mod switch.data matches 17 at @s in switch:game run particle cloud 108 ~0.5 6110 2 0 55 0 250 force
execute if score #rg_dark_forest_hills_mod switch.data matches 17 at @s run clone from minecraft:overworld 106 ~ 6000 111 ~ 6221 to switch:game 106 ~0 6000 strict replace force

execute if score #rg_dark_forest_hills_mod switch.data matches 18 at @s in switch:game run particle cloud 114 ~0.5 6110 2 0 55 0 250 force
execute if score #rg_dark_forest_hills_mod switch.data matches 18 at @s run clone from minecraft:overworld 112 ~ 6000 117 ~ 6221 to switch:game 112 ~0 6000 strict replace force

execute if score #rg_dark_forest_hills_mod switch.data matches 19 at @s in switch:game run particle cloud 120 ~0.5 6110 2 0 55 0 250 force
execute if score #rg_dark_forest_hills_mod switch.data matches 19 at @s run clone from minecraft:overworld 118 ~ 6000 123 ~ 6221 to switch:game 118 ~0 6000 strict replace force

execute if score #rg_dark_forest_hills_mod switch.data matches 20 at @s in switch:game run particle cloud 127 ~0.5 6110 3 0 55 0 250 force
execute if score #rg_dark_forest_hills_mod switch.data matches 20 at @s run clone from minecraft:overworld 124 ~ 6000 130 ~ 6221 to switch:game 124 ~0 6000 strict replace force

execute if score #rg_dark_forest_hills_mod switch.data matches 21 at @s in switch:game run particle cloud 133 ~0.5 6110 2 0 55 0 250 force
execute if score #rg_dark_forest_hills_mod switch.data matches 21 at @s run clone from minecraft:overworld 131 ~ 6000 136 ~ 6221 to switch:game 131 ~0 6000 strict replace force

execute if score #rg_dark_forest_hills_mod switch.data matches 22 at @s in switch:game run particle cloud 140 ~0.5 6110 3 0 55 0 250 force
execute if score #rg_dark_forest_hills_mod switch.data matches 22 at @s run clone from minecraft:overworld 137 ~ 6000 143 ~ 6221 to switch:game 137 ~0 6000 strict replace force

scoreboard players add #rg_dark_forest_hills_mod switch.data 1
execute if score #rg_dark_forest_hills_mod switch.data matches 23 in switch:game run kill @e[type=item,x=71,y=100,z=6110,distance=..1000]
execute if score #rg_dark_forest_hills_mod switch.data matches 23 run scoreboard players add #rg_dark_forest_hills_y switch.data 1
execute if score #rg_dark_forest_hills_mod switch.data matches 23 run scoreboard players set #rg_dark_forest_hills_mod switch.data 0

kill @s

