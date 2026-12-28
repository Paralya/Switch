
#> switch:maps/survival/minigolf/regeneration_on_marker
#
# @within	switch:maps/survival/minigolf/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_minigolf_y switch.data

execute if score #rg_minigolf_mod switch.data matches 0 at @s in switch:game run particle cloud 10004 ~0.5 8070 4 0 35 0 250 force
execute if score #rg_minigolf_mod switch.data matches 0 at @s run clone from minecraft:overworld 10000 ~ 8000 10008 ~ 8140 to switch:game 10000 ~0 8000 strict replace force

execute if score #rg_minigolf_mod switch.data matches 1 at @s in switch:game run particle cloud 10013 ~0.5 8070 4 0 35 0 250 force
execute if score #rg_minigolf_mod switch.data matches 1 at @s run clone from minecraft:overworld 10009 ~ 8000 10017 ~ 8140 to switch:game 10009 ~0 8000 strict replace force

execute if score #rg_minigolf_mod switch.data matches 2 at @s in switch:game run particle cloud 10022 ~0.5 8070 4 0 35 0 250 force
execute if score #rg_minigolf_mod switch.data matches 2 at @s run clone from minecraft:overworld 10018 ~ 8000 10027 ~ 8140 to switch:game 10018 ~0 8000 strict replace force

execute if score #rg_minigolf_mod switch.data matches 3 at @s in switch:game run particle cloud 10032 ~0.5 8070 4 0 35 0 250 force
execute if score #rg_minigolf_mod switch.data matches 3 at @s run clone from minecraft:overworld 10028 ~ 8000 10036 ~ 8140 to switch:game 10028 ~0 8000 strict replace force

execute if score #rg_minigolf_mod switch.data matches 4 at @s in switch:game run particle cloud 10041 ~0.5 8070 4 0 35 0 250 force
execute if score #rg_minigolf_mod switch.data matches 4 at @s run clone from minecraft:overworld 10037 ~ 8000 10045 ~ 8140 to switch:game 10037 ~0 8000 strict replace force

execute if score #rg_minigolf_mod switch.data matches 5 at @s in switch:game run particle cloud 10050 ~0.5 8070 4 0 35 0 250 force
execute if score #rg_minigolf_mod switch.data matches 5 at @s run clone from minecraft:overworld 10046 ~ 8000 10054 ~ 8140 to switch:game 10046 ~0 8000 strict replace force

execute if score #rg_minigolf_mod switch.data matches 6 at @s in switch:game run particle cloud 10059 ~0.5 8070 4 0 35 0 250 force
execute if score #rg_minigolf_mod switch.data matches 6 at @s run clone from minecraft:overworld 10055 ~ 8000 10064 ~ 8140 to switch:game 10055 ~0 8000 strict replace force

execute if score #rg_minigolf_mod switch.data matches 7 at @s in switch:game run particle cloud 10069 ~0.5 8070 4 0 35 0 250 force
execute if score #rg_minigolf_mod switch.data matches 7 at @s run clone from minecraft:overworld 10065 ~ 8000 10073 ~ 8140 to switch:game 10065 ~0 8000 strict replace force

execute if score #rg_minigolf_mod switch.data matches 8 at @s in switch:game run particle cloud 10078 ~0.5 8070 4 0 35 0 250 force
execute if score #rg_minigolf_mod switch.data matches 8 at @s run clone from minecraft:overworld 10074 ~ 8000 10082 ~ 8140 to switch:game 10074 ~0 8000 strict replace force

execute if score #rg_minigolf_mod switch.data matches 9 at @s in switch:game run particle cloud 10087 ~0.5 8070 4 0 35 0 250 force
execute if score #rg_minigolf_mod switch.data matches 9 at @s run clone from minecraft:overworld 10083 ~ 8000 10091 ~ 8140 to switch:game 10083 ~0 8000 strict replace force

execute if score #rg_minigolf_mod switch.data matches 10 at @s in switch:game run particle cloud 10096 ~0.5 8070 4 0 35 0 250 force
execute if score #rg_minigolf_mod switch.data matches 10 at @s run clone from minecraft:overworld 10092 ~ 8000 10100 ~ 8140 to switch:game 10092 ~0 8000 strict replace force

execute if score #rg_minigolf_mod switch.data matches 11 at @s in switch:game run particle cloud 10105 ~0.5 8070 4 0 35 0 250 force
execute if score #rg_minigolf_mod switch.data matches 11 at @s run clone from minecraft:overworld 10101 ~ 8000 10110 ~ 8140 to switch:game 10101 ~0 8000 strict replace force

execute if score #rg_minigolf_mod switch.data matches 12 at @s in switch:game run particle cloud 10115 ~0.5 8070 4 0 35 0 250 force
execute if score #rg_minigolf_mod switch.data matches 12 at @s run clone from minecraft:overworld 10111 ~ 8000 10119 ~ 8140 to switch:game 10111 ~0 8000 strict replace force

execute if score #rg_minigolf_mod switch.data matches 13 at @s in switch:game run particle cloud 10124 ~0.5 8070 4 0 35 0 250 force
execute if score #rg_minigolf_mod switch.data matches 13 at @s run clone from minecraft:overworld 10120 ~ 8000 10128 ~ 8140 to switch:game 10120 ~0 8000 strict replace force

execute if score #rg_minigolf_mod switch.data matches 14 at @s in switch:game run particle cloud 10133 ~0.5 8070 4 0 35 0 250 force
execute if score #rg_minigolf_mod switch.data matches 14 at @s run clone from minecraft:overworld 10129 ~ 8000 10137 ~ 8140 to switch:game 10129 ~0 8000 strict replace force

execute if score #rg_minigolf_mod switch.data matches 15 at @s in switch:game run particle cloud 10142 ~0.5 8070 4 0 35 0 250 force
execute if score #rg_minigolf_mod switch.data matches 15 at @s run clone from minecraft:overworld 10138 ~ 8000 10147 ~ 8140 to switch:game 10138 ~0 8000 strict replace force

execute if score #rg_minigolf_mod switch.data matches 16 at @s in switch:game run particle cloud 10152 ~0.5 8070 4 0 35 0 250 force
execute if score #rg_minigolf_mod switch.data matches 16 at @s run clone from minecraft:overworld 10148 ~ 8000 10156 ~ 8140 to switch:game 10148 ~0 8000 strict replace force

execute if score #rg_minigolf_mod switch.data matches 17 at @s in switch:game run particle cloud 10161 ~0.5 8070 4 0 35 0 250 force
execute if score #rg_minigolf_mod switch.data matches 17 at @s run clone from minecraft:overworld 10157 ~ 8000 10166 ~ 8140 to switch:game 10157 ~0 8000 strict replace force

scoreboard players add #rg_minigolf_mod switch.data 1
execute if score #rg_minigolf_mod switch.data matches 18 in switch:game run kill @e[type=item,x=10083,y=84,z=8070,distance=..1000]
execute if score #rg_minigolf_mod switch.data matches 18 run scoreboard players add #rg_minigolf_y switch.data 1
execute if score #rg_minigolf_mod switch.data matches 18 run scoreboard players set #rg_minigolf_mod switch.data 0

kill @s

