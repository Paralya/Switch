
#> switch:maps/survival/jayl_dark_forest/regeneration_on_marker
#
# @within	switch:maps/survival/jayl_dark_forest/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_jayl_dark_forest_y switch.data

execute if score #rg_jayl_dark_forest_mod switch.data matches 0 at @s in switch:game run particle cloud 6004 ~0.5 4063 4 0 31 0 250 force
execute if score #rg_jayl_dark_forest_mod switch.data matches 0 at @s run clone from minecraft:overworld 6000 ~ 4000 6009 ~ 4127 to switch:game 6000 ~0 4000 strict replace force

execute if score #rg_jayl_dark_forest_mod switch.data matches 1 at @s in switch:game run particle cloud 6015 ~0.5 4063 5 0 31 0 250 force
execute if score #rg_jayl_dark_forest_mod switch.data matches 1 at @s run clone from minecraft:overworld 6010 ~ 4000 6020 ~ 4127 to switch:game 6010 ~0 4000 strict replace force

execute if score #rg_jayl_dark_forest_mod switch.data matches 2 at @s in switch:game run particle cloud 6025 ~0.5 4063 4 0 31 0 250 force
execute if score #rg_jayl_dark_forest_mod switch.data matches 2 at @s run clone from minecraft:overworld 6021 ~ 4000 6030 ~ 4127 to switch:game 6021 ~0 4000 strict replace force

execute if score #rg_jayl_dark_forest_mod switch.data matches 3 at @s in switch:game run particle cloud 6036 ~0.5 4063 5 0 31 0 250 force
execute if score #rg_jayl_dark_forest_mod switch.data matches 3 at @s run clone from minecraft:overworld 6031 ~ 4000 6041 ~ 4127 to switch:game 6031 ~0 4000 strict replace force

execute if score #rg_jayl_dark_forest_mod switch.data matches 4 at @s in switch:game run particle cloud 6046 ~0.5 4063 4 0 31 0 250 force
execute if score #rg_jayl_dark_forest_mod switch.data matches 4 at @s run clone from minecraft:overworld 6042 ~ 4000 6051 ~ 4127 to switch:game 6042 ~0 4000 strict replace force

execute if score #rg_jayl_dark_forest_mod switch.data matches 5 at @s in switch:game run particle cloud 6056 ~0.5 4063 4 0 31 0 250 force
execute if score #rg_jayl_dark_forest_mod switch.data matches 5 at @s run clone from minecraft:overworld 6052 ~ 4000 6061 ~ 4127 to switch:game 6052 ~0 4000 strict replace force

execute if score #rg_jayl_dark_forest_mod switch.data matches 6 at @s in switch:game run particle cloud 6067 ~0.5 4063 5 0 31 0 250 force
execute if score #rg_jayl_dark_forest_mod switch.data matches 6 at @s run clone from minecraft:overworld 6062 ~ 4000 6072 ~ 4127 to switch:game 6062 ~0 4000 strict replace force

execute if score #rg_jayl_dark_forest_mod switch.data matches 7 at @s in switch:game run particle cloud 6077 ~0.5 4063 4 0 31 0 250 force
execute if score #rg_jayl_dark_forest_mod switch.data matches 7 at @s run clone from minecraft:overworld 6073 ~ 4000 6082 ~ 4127 to switch:game 6073 ~0 4000 strict replace force

execute if score #rg_jayl_dark_forest_mod switch.data matches 8 at @s in switch:game run particle cloud 6088 ~0.5 4063 5 0 31 0 250 force
execute if score #rg_jayl_dark_forest_mod switch.data matches 8 at @s run clone from minecraft:overworld 6083 ~ 4000 6093 ~ 4127 to switch:game 6083 ~0 4000 strict replace force

execute if score #rg_jayl_dark_forest_mod switch.data matches 9 at @s in switch:game run particle cloud 6098 ~0.5 4063 4 0 31 0 250 force
execute if score #rg_jayl_dark_forest_mod switch.data matches 9 at @s run clone from minecraft:overworld 6094 ~ 4000 6103 ~ 4127 to switch:game 6094 ~0 4000 strict replace force

execute if score #rg_jayl_dark_forest_mod switch.data matches 10 at @s in switch:game run particle cloud 6108 ~0.5 4063 4 0 31 0 250 force
execute if score #rg_jayl_dark_forest_mod switch.data matches 10 at @s run clone from minecraft:overworld 6104 ~ 4000 6113 ~ 4127 to switch:game 6104 ~0 4000 strict replace force

execute if score #rg_jayl_dark_forest_mod switch.data matches 11 at @s in switch:game run particle cloud 6119 ~0.5 4063 5 0 31 0 250 force
execute if score #rg_jayl_dark_forest_mod switch.data matches 11 at @s run clone from minecraft:overworld 6114 ~ 4000 6124 ~ 4127 to switch:game 6114 ~0 4000 strict replace force

execute if score #rg_jayl_dark_forest_mod switch.data matches 12 at @s in switch:game run particle cloud 6129 ~0.5 4063 4 0 31 0 250 force
execute if score #rg_jayl_dark_forest_mod switch.data matches 12 at @s run clone from minecraft:overworld 6125 ~ 4000 6134 ~ 4127 to switch:game 6125 ~0 4000 strict replace force

execute if score #rg_jayl_dark_forest_mod switch.data matches 13 at @s in switch:game run particle cloud 6139 ~0.5 4063 4 0 31 0 250 force
execute if score #rg_jayl_dark_forest_mod switch.data matches 13 at @s run clone from minecraft:overworld 6135 ~ 4000 6144 ~ 4127 to switch:game 6135 ~0 4000 strict replace force

execute if score #rg_jayl_dark_forest_mod switch.data matches 14 at @s in switch:game run particle cloud 6150 ~0.5 4063 5 0 31 0 250 force
execute if score #rg_jayl_dark_forest_mod switch.data matches 14 at @s run clone from minecraft:overworld 6145 ~ 4000 6155 ~ 4127 to switch:game 6145 ~0 4000 strict replace force

execute if score #rg_jayl_dark_forest_mod switch.data matches 15 at @s in switch:game run particle cloud 6160 ~0.5 4063 4 0 31 0 250 force
execute if score #rg_jayl_dark_forest_mod switch.data matches 15 at @s run clone from minecraft:overworld 6156 ~ 4000 6165 ~ 4127 to switch:game 6156 ~0 4000 strict replace force

execute if score #rg_jayl_dark_forest_mod switch.data matches 16 at @s in switch:game run particle cloud 6171 ~0.5 4063 5 0 31 0 250 force
execute if score #rg_jayl_dark_forest_mod switch.data matches 16 at @s run clone from minecraft:overworld 6166 ~ 4000 6176 ~ 4127 to switch:game 6166 ~0 4000 strict replace force

execute if score #rg_jayl_dark_forest_mod switch.data matches 17 at @s in switch:game run particle cloud 6182 ~0.5 4063 5 0 31 0 250 force
execute if score #rg_jayl_dark_forest_mod switch.data matches 17 at @s run clone from minecraft:overworld 6177 ~ 4000 6187 ~ 4127 to switch:game 6177 ~0 4000 strict replace force

scoreboard players add #rg_jayl_dark_forest_mod switch.data 1
execute if score #rg_jayl_dark_forest_mod switch.data matches 18 in switch:game run kill @e[type=item,x=6093,y=100,z=4063,distance=..1000]
execute if score #rg_jayl_dark_forest_mod switch.data matches 18 run scoreboard players add #rg_jayl_dark_forest_y switch.data 1
execute if score #rg_jayl_dark_forest_mod switch.data matches 18 run scoreboard players set #rg_jayl_dark_forest_mod switch.data 0

kill @s

