
#> switch:maps/survival/gg_grass_2/regeneration_on_marker
#
# @within	switch:maps/survival/gg_grass_2/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_gg_grass_2_y switch.data

execute if score #rg_gg_grass_2_mod switch.data matches 0 at @s in switch:game run particle cloud 10004 ~0.5 8023 3 0 11 0 250 force
execute if score #rg_gg_grass_2_mod switch.data matches 0 at @s run clone from minecraft:overworld 10001 ~ 8001 10008 ~ 8046 to switch:game 10001 ~0 8001 strict replace force

execute if score #rg_gg_grass_2_mod switch.data matches 1 at @s in switch:game run particle cloud 10012 ~0.5 8023 3 0 11 0 250 force
execute if score #rg_gg_grass_2_mod switch.data matches 1 at @s run clone from minecraft:overworld 10009 ~ 8001 10016 ~ 8046 to switch:game 10009 ~0 8001 strict replace force

execute if score #rg_gg_grass_2_mod switch.data matches 2 at @s in switch:game run particle cloud 10020 ~0.5 8023 3 0 11 0 250 force
execute if score #rg_gg_grass_2_mod switch.data matches 2 at @s run clone from minecraft:overworld 10017 ~ 8001 10024 ~ 8046 to switch:game 10017 ~0 8001 strict replace force

execute if score #rg_gg_grass_2_mod switch.data matches 3 at @s in switch:game run particle cloud 10028 ~0.5 8023 3 0 11 0 250 force
execute if score #rg_gg_grass_2_mod switch.data matches 3 at @s run clone from minecraft:overworld 10025 ~ 8001 10032 ~ 8046 to switch:game 10025 ~0 8001 strict replace force

execute if score #rg_gg_grass_2_mod switch.data matches 4 at @s in switch:game run particle cloud 10037 ~0.5 8023 4 0 11 0 250 force
execute if score #rg_gg_grass_2_mod switch.data matches 4 at @s run clone from minecraft:overworld 10033 ~ 8001 10041 ~ 8046 to switch:game 10033 ~0 8001 strict replace force

scoreboard players add #rg_gg_grass_2_mod switch.data 1
execute if score #rg_gg_grass_2_mod switch.data matches 5 in switch:game run kill @e[type=item,x=10021,y=84,z=8023,distance=..1000]
execute if score #rg_gg_grass_2_mod switch.data matches 5 run scoreboard players add #rg_gg_grass_2_y switch.data 1
execute if score #rg_gg_grass_2_mod switch.data matches 5 run scoreboard players set #rg_gg_grass_2_mod switch.data 0

kill @s

