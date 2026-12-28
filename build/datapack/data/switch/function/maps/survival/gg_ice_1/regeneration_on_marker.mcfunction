
#> switch:maps/survival/gg_ice_1/regeneration_on_marker
#
# @within	switch:maps/survival/gg_ice_1/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_gg_ice_1_y switch.data

execute if score #rg_gg_ice_1_mod switch.data matches 0 at @s in switch:game run particle cloud 10086 ~0.5 8069 3 0 11 0 250 force
execute if score #rg_gg_ice_1_mod switch.data matches 0 at @s run clone from minecraft:overworld 10083 ~ 8047 10090 ~ 8092 to switch:game 10083 ~0 8047 strict replace force

execute if score #rg_gg_ice_1_mod switch.data matches 1 at @s in switch:game run particle cloud 10094 ~0.5 8069 3 0 11 0 250 force
execute if score #rg_gg_ice_1_mod switch.data matches 1 at @s run clone from minecraft:overworld 10091 ~ 8047 10098 ~ 8092 to switch:game 10091 ~0 8047 strict replace force

execute if score #rg_gg_ice_1_mod switch.data matches 2 at @s in switch:game run particle cloud 10102 ~0.5 8069 3 0 11 0 250 force
execute if score #rg_gg_ice_1_mod switch.data matches 2 at @s run clone from minecraft:overworld 10099 ~ 8047 10106 ~ 8092 to switch:game 10099 ~0 8047 strict replace force

execute if score #rg_gg_ice_1_mod switch.data matches 3 at @s in switch:game run particle cloud 10110 ~0.5 8069 3 0 11 0 250 force
execute if score #rg_gg_ice_1_mod switch.data matches 3 at @s run clone from minecraft:overworld 10107 ~ 8047 10114 ~ 8092 to switch:game 10107 ~0 8047 strict replace force

execute if score #rg_gg_ice_1_mod switch.data matches 4 at @s in switch:game run particle cloud 10119 ~0.5 8069 4 0 11 0 250 force
execute if score #rg_gg_ice_1_mod switch.data matches 4 at @s run clone from minecraft:overworld 10115 ~ 8047 10123 ~ 8092 to switch:game 10115 ~0 8047 strict replace force

scoreboard players add #rg_gg_ice_1_mod switch.data 1
execute if score #rg_gg_ice_1_mod switch.data matches 5 in switch:game run kill @e[type=item,x=10103,y=84,z=8069,distance=..1000]
execute if score #rg_gg_ice_1_mod switch.data matches 5 run scoreboard players add #rg_gg_ice_1_y switch.data 1
execute if score #rg_gg_ice_1_mod switch.data matches 5 run scoreboard players set #rg_gg_ice_1_mod switch.data 0

kill @s

