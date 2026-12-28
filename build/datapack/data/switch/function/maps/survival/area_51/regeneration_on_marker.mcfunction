
#> switch:maps/survival/area_51/regeneration_on_marker
#
# @within	switch:maps/survival/area_51/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_area_51_y switch.data

execute if score #rg_area_51_mod switch.data matches 0 at @s in switch:game run particle cloud 4 ~0.5 2063 4 0 31 0 250 force
execute if score #rg_area_51_mod switch.data matches 0 at @s run clone from minecraft:overworld 0 ~ 2000 8 ~ 2126 to switch:game 0 ~0 2000 strict replace force

execute if score #rg_area_51_mod switch.data matches 1 at @s in switch:game run particle cloud 13 ~0.5 2063 4 0 31 0 250 force
execute if score #rg_area_51_mod switch.data matches 1 at @s run clone from minecraft:overworld 9 ~ 2000 17 ~ 2126 to switch:game 9 ~0 2000 strict replace force

execute if score #rg_area_51_mod switch.data matches 2 at @s in switch:game run particle cloud 22 ~0.5 2063 4 0 31 0 250 force
execute if score #rg_area_51_mod switch.data matches 2 at @s run clone from minecraft:overworld 18 ~ 2000 26 ~ 2126 to switch:game 18 ~0 2000 strict replace force

execute if score #rg_area_51_mod switch.data matches 3 at @s in switch:game run particle cloud 31 ~0.5 2063 4 0 31 0 250 force
execute if score #rg_area_51_mod switch.data matches 3 at @s run clone from minecraft:overworld 27 ~ 2000 35 ~ 2126 to switch:game 27 ~0 2000 strict replace force

execute if score #rg_area_51_mod switch.data matches 4 at @s in switch:game run particle cloud 40 ~0.5 2063 4 0 31 0 250 force
execute if score #rg_area_51_mod switch.data matches 4 at @s run clone from minecraft:overworld 36 ~ 2000 44 ~ 2126 to switch:game 36 ~0 2000 strict replace force

execute if score #rg_area_51_mod switch.data matches 5 at @s in switch:game run particle cloud 49 ~0.5 2063 4 0 31 0 250 force
execute if score #rg_area_51_mod switch.data matches 5 at @s run clone from minecraft:overworld 45 ~ 2000 53 ~ 2126 to switch:game 45 ~0 2000 strict replace force

execute if score #rg_area_51_mod switch.data matches 6 at @s in switch:game run particle cloud 58 ~0.5 2063 4 0 31 0 250 force
execute if score #rg_area_51_mod switch.data matches 6 at @s run clone from minecraft:overworld 54 ~ 2000 62 ~ 2126 to switch:game 54 ~0 2000 strict replace force

execute if score #rg_area_51_mod switch.data matches 7 at @s in switch:game run particle cloud 67 ~0.5 2063 4 0 31 0 250 force
execute if score #rg_area_51_mod switch.data matches 7 at @s run clone from minecraft:overworld 63 ~ 2000 71 ~ 2126 to switch:game 63 ~0 2000 strict replace force

execute if score #rg_area_51_mod switch.data matches 8 at @s in switch:game run particle cloud 76 ~0.5 2063 4 0 31 0 250 force
execute if score #rg_area_51_mod switch.data matches 8 at @s run clone from minecraft:overworld 72 ~ 2000 80 ~ 2126 to switch:game 72 ~0 2000 strict replace force

execute if score #rg_area_51_mod switch.data matches 9 at @s in switch:game run particle cloud 85 ~0.5 2063 4 0 31 0 250 force
execute if score #rg_area_51_mod switch.data matches 9 at @s run clone from minecraft:overworld 81 ~ 2000 89 ~ 2126 to switch:game 81 ~0 2000 strict replace force

execute if score #rg_area_51_mod switch.data matches 10 at @s in switch:game run particle cloud 94 ~0.5 2063 4 0 31 0 250 force
execute if score #rg_area_51_mod switch.data matches 10 at @s run clone from minecraft:overworld 90 ~ 2000 98 ~ 2126 to switch:game 90 ~0 2000 strict replace force

execute if score #rg_area_51_mod switch.data matches 11 at @s in switch:game run particle cloud 103 ~0.5 2063 4 0 31 0 250 force
execute if score #rg_area_51_mod switch.data matches 11 at @s run clone from minecraft:overworld 99 ~ 2000 108 ~ 2126 to switch:game 99 ~0 2000 strict replace force

scoreboard players add #rg_area_51_mod switch.data 1
execute if score #rg_area_51_mod switch.data matches 12 in switch:game run kill @e[type=item,x=54,y=100,z=2063,distance=..1000]
execute if score #rg_area_51_mod switch.data matches 12 run scoreboard players add #rg_area_51_y switch.data 1
execute if score #rg_area_51_mod switch.data matches 12 run scoreboard players set #rg_area_51_mod switch.data 0

kill @s

