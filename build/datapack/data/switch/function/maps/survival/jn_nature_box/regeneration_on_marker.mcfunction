
#> switch:maps/survival/jn_nature_box/regeneration_on_marker
#
# @within	switch:maps/survival/jn_nature_box/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_jn_nature_box_y switch.data

execute if score #rg_jn_nature_box_mod switch.data matches 0 at @s in switch:game run particle cloud 4 ~0.5 10067 4 0 33 0 250 force
execute if score #rg_jn_nature_box_mod switch.data matches 0 at @s run clone from minecraft:overworld 0 ~ 10000 9 ~ 10134 to switch:game 0 ~0 10000 strict replace force

execute if score #rg_jn_nature_box_mod switch.data matches 1 at @s in switch:game run particle cloud 14 ~0.5 10067 4 0 33 0 250 force
execute if score #rg_jn_nature_box_mod switch.data matches 1 at @s run clone from minecraft:overworld 10 ~ 10000 18 ~ 10134 to switch:game 10 ~0 10000 strict replace force

execute if score #rg_jn_nature_box_mod switch.data matches 2 at @s in switch:game run particle cloud 23 ~0.5 10067 4 0 33 0 250 force
execute if score #rg_jn_nature_box_mod switch.data matches 2 at @s run clone from minecraft:overworld 19 ~ 10000 28 ~ 10134 to switch:game 19 ~0 10000 strict replace force

execute if score #rg_jn_nature_box_mod switch.data matches 3 at @s in switch:game run particle cloud 33 ~0.5 10067 4 0 33 0 250 force
execute if score #rg_jn_nature_box_mod switch.data matches 3 at @s run clone from minecraft:overworld 29 ~ 10000 37 ~ 10134 to switch:game 29 ~0 10000 strict replace force

execute if score #rg_jn_nature_box_mod switch.data matches 4 at @s in switch:game run particle cloud 42 ~0.5 10067 4 0 33 0 250 force
execute if score #rg_jn_nature_box_mod switch.data matches 4 at @s run clone from minecraft:overworld 38 ~ 10000 47 ~ 10134 to switch:game 38 ~0 10000 strict replace force

execute if score #rg_jn_nature_box_mod switch.data matches 5 at @s in switch:game run particle cloud 52 ~0.5 10067 4 0 33 0 250 force
execute if score #rg_jn_nature_box_mod switch.data matches 5 at @s run clone from minecraft:overworld 48 ~ 10000 57 ~ 10134 to switch:game 48 ~0 10000 strict replace force

execute if score #rg_jn_nature_box_mod switch.data matches 6 at @s in switch:game run particle cloud 62 ~0.5 10067 4 0 33 0 250 force
execute if score #rg_jn_nature_box_mod switch.data matches 6 at @s run clone from minecraft:overworld 58 ~ 10000 66 ~ 10134 to switch:game 58 ~0 10000 strict replace force

execute if score #rg_jn_nature_box_mod switch.data matches 7 at @s in switch:game run particle cloud 71 ~0.5 10067 4 0 33 0 250 force
execute if score #rg_jn_nature_box_mod switch.data matches 7 at @s run clone from minecraft:overworld 67 ~ 10000 76 ~ 10134 to switch:game 67 ~0 10000 strict replace force

execute if score #rg_jn_nature_box_mod switch.data matches 8 at @s in switch:game run particle cloud 81 ~0.5 10067 4 0 33 0 250 force
execute if score #rg_jn_nature_box_mod switch.data matches 8 at @s run clone from minecraft:overworld 77 ~ 10000 85 ~ 10134 to switch:game 77 ~0 10000 strict replace force

execute if score #rg_jn_nature_box_mod switch.data matches 9 at @s in switch:game run particle cloud 90 ~0.5 10067 4 0 33 0 250 force
execute if score #rg_jn_nature_box_mod switch.data matches 9 at @s run clone from minecraft:overworld 86 ~ 10000 95 ~ 10134 to switch:game 86 ~0 10000 strict replace force

execute if score #rg_jn_nature_box_mod switch.data matches 10 at @s in switch:game run particle cloud 100 ~0.5 10067 4 0 33 0 250 force
execute if score #rg_jn_nature_box_mod switch.data matches 10 at @s run clone from minecraft:overworld 96 ~ 10000 105 ~ 10134 to switch:game 96 ~0 10000 strict replace force

execute if score #rg_jn_nature_box_mod switch.data matches 11 at @s in switch:game run particle cloud 110 ~0.5 10067 4 0 33 0 250 force
execute if score #rg_jn_nature_box_mod switch.data matches 11 at @s run clone from minecraft:overworld 106 ~ 10000 114 ~ 10134 to switch:game 106 ~0 10000 strict replace force

execute if score #rg_jn_nature_box_mod switch.data matches 12 at @s in switch:game run particle cloud 119 ~0.5 10067 4 0 33 0 250 force
execute if score #rg_jn_nature_box_mod switch.data matches 12 at @s run clone from minecraft:overworld 115 ~ 10000 124 ~ 10134 to switch:game 115 ~0 10000 strict replace force

execute if score #rg_jn_nature_box_mod switch.data matches 13 at @s in switch:game run particle cloud 129 ~0.5 10067 4 0 33 0 250 force
execute if score #rg_jn_nature_box_mod switch.data matches 13 at @s run clone from minecraft:overworld 125 ~ 10000 133 ~ 10134 to switch:game 125 ~0 10000 strict replace force

execute if score #rg_jn_nature_box_mod switch.data matches 14 at @s in switch:game run particle cloud 138 ~0.5 10067 4 0 33 0 250 force
execute if score #rg_jn_nature_box_mod switch.data matches 14 at @s run clone from minecraft:overworld 134 ~ 10000 143 ~ 10134 to switch:game 134 ~0 10000 strict replace force

execute if score #rg_jn_nature_box_mod switch.data matches 15 at @s in switch:game run particle cloud 148 ~0.5 10067 4 0 33 0 250 force
execute if score #rg_jn_nature_box_mod switch.data matches 15 at @s run clone from minecraft:overworld 144 ~ 10000 153 ~ 10134 to switch:game 144 ~0 10000 strict replace force

execute if score #rg_jn_nature_box_mod switch.data matches 16 at @s in switch:game run particle cloud 158 ~0.5 10067 4 0 33 0 250 force
execute if score #rg_jn_nature_box_mod switch.data matches 16 at @s run clone from minecraft:overworld 154 ~ 10000 162 ~ 10134 to switch:game 154 ~0 10000 strict replace force

execute if score #rg_jn_nature_box_mod switch.data matches 17 at @s in switch:game run particle cloud 167 ~0.5 10067 4 0 33 0 250 force
execute if score #rg_jn_nature_box_mod switch.data matches 17 at @s run clone from minecraft:overworld 163 ~ 10000 172 ~ 10134 to switch:game 163 ~0 10000 strict replace force

execute if score #rg_jn_nature_box_mod switch.data matches 18 at @s in switch:game run particle cloud 177 ~0.5 10067 4 0 33 0 250 force
execute if score #rg_jn_nature_box_mod switch.data matches 18 at @s run clone from minecraft:overworld 173 ~ 10000 181 ~ 10134 to switch:game 173 ~0 10000 strict replace force

execute if score #rg_jn_nature_box_mod switch.data matches 19 at @s in switch:game run particle cloud 187 ~0.5 10067 5 0 33 0 250 force
execute if score #rg_jn_nature_box_mod switch.data matches 19 at @s run clone from minecraft:overworld 182 ~ 10000 192 ~ 10134 to switch:game 182 ~0 10000 strict replace force

scoreboard players add #rg_jn_nature_box_mod switch.data 1
execute if score #rg_jn_nature_box_mod switch.data matches 20 in switch:game run kill @e[type=item,x=96,y=100,z=10067,distance=..1000]
execute if score #rg_jn_nature_box_mod switch.data matches 20 run scoreboard players add #rg_jn_nature_box_y switch.data 1
execute if score #rg_jn_nature_box_mod switch.data matches 20 run scoreboard players set #rg_jn_nature_box_mod switch.data 0

kill @s

