
#> switch:maps/survival/gg_desert_1/regeneration_on_marker
#
# @within	switch:maps/survival/gg_desert_1/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_gg_desert_1_y switch.data

execute if score #rg_gg_desert_1_mod switch.data matches 0 at @s in switch:game run particle cloud 10127 ~0.5 8069 3 0 11 0 250 force
execute if score #rg_gg_desert_1_mod switch.data matches 0 at @s run clone from minecraft:overworld 10124 ~ 8047 10131 ~ 8092 to switch:game 10124 ~0 8047 strict replace force

execute if score #rg_gg_desert_1_mod switch.data matches 1 at @s in switch:game run particle cloud 10135 ~0.5 8069 3 0 11 0 250 force
execute if score #rg_gg_desert_1_mod switch.data matches 1 at @s run clone from minecraft:overworld 10132 ~ 8047 10139 ~ 8092 to switch:game 10132 ~0 8047 strict replace force

execute if score #rg_gg_desert_1_mod switch.data matches 2 at @s in switch:game run particle cloud 10143 ~0.5 8069 3 0 11 0 250 force
execute if score #rg_gg_desert_1_mod switch.data matches 2 at @s run clone from minecraft:overworld 10140 ~ 8047 10147 ~ 8092 to switch:game 10140 ~0 8047 strict replace force

execute if score #rg_gg_desert_1_mod switch.data matches 3 at @s in switch:game run particle cloud 10151 ~0.5 8069 3 0 11 0 250 force
execute if score #rg_gg_desert_1_mod switch.data matches 3 at @s run clone from minecraft:overworld 10148 ~ 8047 10155 ~ 8092 to switch:game 10148 ~0 8047 strict replace force

execute if score #rg_gg_desert_1_mod switch.data matches 4 at @s in switch:game run particle cloud 10160 ~0.5 8069 4 0 11 0 250 force
execute if score #rg_gg_desert_1_mod switch.data matches 4 at @s run clone from minecraft:overworld 10156 ~ 8047 10164 ~ 8092 to switch:game 10156 ~0 8047 strict replace force

scoreboard players add #rg_gg_desert_1_mod switch.data 1
execute if score #rg_gg_desert_1_mod switch.data matches 5 in switch:game run kill @e[type=item,x=10144,y=84,z=8069,distance=..1000]
execute if score #rg_gg_desert_1_mod switch.data matches 5 run scoreboard players add #rg_gg_desert_1_y switch.data 1
execute if score #rg_gg_desert_1_mod switch.data matches 5 run scoreboard players set #rg_gg_desert_1_mod switch.data 0

kill @s

