
#> switch:maps/survival/gg_chamber/regeneration_on_marker
#
# @within	switch:maps/survival/gg_chamber/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_gg_chamber_y switch.data

execute if score #rg_gg_chamber_mod switch.data matches 0 at @s in switch:game run particle cloud 10045 ~0.5 8116 3 0 11 0 250 force
execute if score #rg_gg_chamber_mod switch.data matches 0 at @s run clone from minecraft:overworld 10042 ~ 8094 10049 ~ 8138 to switch:game 10042 ~0 8094 strict replace force

execute if score #rg_gg_chamber_mod switch.data matches 1 at @s in switch:game run particle cloud 10053 ~0.5 8116 3 0 11 0 250 force
execute if score #rg_gg_chamber_mod switch.data matches 1 at @s run clone from minecraft:overworld 10050 ~ 8094 10057 ~ 8138 to switch:game 10050 ~0 8094 strict replace force

execute if score #rg_gg_chamber_mod switch.data matches 2 at @s in switch:game run particle cloud 10061 ~0.5 8116 3 0 11 0 250 force
execute if score #rg_gg_chamber_mod switch.data matches 2 at @s run clone from minecraft:overworld 10058 ~ 8094 10064 ~ 8138 to switch:game 10058 ~0 8094 strict replace force

execute if score #rg_gg_chamber_mod switch.data matches 3 at @s in switch:game run particle cloud 10068 ~0.5 8116 3 0 11 0 250 force
execute if score #rg_gg_chamber_mod switch.data matches 3 at @s run clone from minecraft:overworld 10065 ~ 8094 10072 ~ 8138 to switch:game 10065 ~0 8094 strict replace force

execute if score #rg_gg_chamber_mod switch.data matches 4 at @s in switch:game run particle cloud 10077 ~0.5 8116 4 0 11 0 250 force
execute if score #rg_gg_chamber_mod switch.data matches 4 at @s run clone from minecraft:overworld 10073 ~ 8094 10081 ~ 8138 to switch:game 10073 ~0 8094 strict replace force

scoreboard players add #rg_gg_chamber_mod switch.data 1
execute if score #rg_gg_chamber_mod switch.data matches 5 in switch:game run kill @e[type=item,x=10061,y=84,z=8116,distance=..1000]
execute if score #rg_gg_chamber_mod switch.data matches 5 run scoreboard players add #rg_gg_chamber_y switch.data 1
execute if score #rg_gg_chamber_mod switch.data matches 5 run scoreboard players set #rg_gg_chamber_mod switch.data 0

kill @s

