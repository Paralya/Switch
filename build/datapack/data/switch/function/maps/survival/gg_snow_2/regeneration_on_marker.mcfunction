
#> switch:maps/survival/gg_snow_2/regeneration_on_marker
#
# @within	switch:maps/survival/gg_snow_2/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_gg_snow_2_y switch.data

execute if score #rg_gg_snow_2_mod switch.data matches 0 at @s in switch:game run particle cloud 10045 ~0.5 8069 3 0 11 0 250 force
execute if score #rg_gg_snow_2_mod switch.data matches 0 at @s run clone from minecraft:overworld 10042 ~ 8047 10049 ~ 8092 to switch:game 10042 ~0 8047 strict replace force

execute if score #rg_gg_snow_2_mod switch.data matches 1 at @s in switch:game run particle cloud 10053 ~0.5 8069 3 0 11 0 250 force
execute if score #rg_gg_snow_2_mod switch.data matches 1 at @s run clone from minecraft:overworld 10050 ~ 8047 10057 ~ 8092 to switch:game 10050 ~0 8047 strict replace force

execute if score #rg_gg_snow_2_mod switch.data matches 2 at @s in switch:game run particle cloud 10061 ~0.5 8069 3 0 11 0 250 force
execute if score #rg_gg_snow_2_mod switch.data matches 2 at @s run clone from minecraft:overworld 10058 ~ 8047 10065 ~ 8092 to switch:game 10058 ~0 8047 strict replace force

execute if score #rg_gg_snow_2_mod switch.data matches 3 at @s in switch:game run particle cloud 10069 ~0.5 8069 3 0 11 0 250 force
execute if score #rg_gg_snow_2_mod switch.data matches 3 at @s run clone from minecraft:overworld 10066 ~ 8047 10073 ~ 8092 to switch:game 10066 ~0 8047 strict replace force

execute if score #rg_gg_snow_2_mod switch.data matches 4 at @s in switch:game run particle cloud 10078 ~0.5 8069 4 0 11 0 250 force
execute if score #rg_gg_snow_2_mod switch.data matches 4 at @s run clone from minecraft:overworld 10074 ~ 8047 10082 ~ 8092 to switch:game 10074 ~0 8047 strict replace force

scoreboard players add #rg_gg_snow_2_mod switch.data 1
execute if score #rg_gg_snow_2_mod switch.data matches 5 in switch:game run kill @e[type=item,x=10062,y=84,z=8069,distance=..1000]
execute if score #rg_gg_snow_2_mod switch.data matches 5 run scoreboard players add #rg_gg_snow_2_y switch.data 1
execute if score #rg_gg_snow_2_mod switch.data matches 5 run scoreboard players set #rg_gg_snow_2_mod switch.data 0

kill @s

