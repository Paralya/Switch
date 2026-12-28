
#> switch:maps/survival/charly_murder_2018/regeneration_on_marker
#
# @within	switch:maps/survival/charly_murder_2018/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_charly_murder_2018_y switch.data

execute if score #rg_charly_murder_2018_mod switch.data matches 0 at @s in switch:game run particle cloud -7996 ~0.5 10026 4 0 13 0 250 force
execute if score #rg_charly_murder_2018_mod switch.data matches 0 at @s run clone from minecraft:overworld -8000 ~ 10000 -7991 ~ 10053 to switch:game -8000 ~0 10000 strict replace force

execute if score #rg_charly_murder_2018_mod switch.data matches 1 at @s in switch:game run particle cloud -7985 ~0.5 10026 5 0 13 0 250 force
execute if score #rg_charly_murder_2018_mod switch.data matches 1 at @s run clone from minecraft:overworld -7990 ~ 10000 -7980 ~ 10053 to switch:game -7990 ~0 10000 strict replace force

execute if score #rg_charly_murder_2018_mod switch.data matches 2 at @s in switch:game run particle cloud -7975 ~0.5 10026 4 0 13 0 250 force
execute if score #rg_charly_murder_2018_mod switch.data matches 2 at @s run clone from minecraft:overworld -7979 ~ 10000 -7970 ~ 10053 to switch:game -7979 ~0 10000 strict replace force

execute if score #rg_charly_murder_2018_mod switch.data matches 3 at @s in switch:game run particle cloud -7964 ~0.5 10026 5 0 13 0 250 force
execute if score #rg_charly_murder_2018_mod switch.data matches 3 at @s run clone from minecraft:overworld -7969 ~ 10000 -7959 ~ 10053 to switch:game -7969 ~0 10000 strict replace force

execute if score #rg_charly_murder_2018_mod switch.data matches 4 at @s in switch:game run particle cloud -7953 ~0.5 10026 5 0 13 0 250 force
execute if score #rg_charly_murder_2018_mod switch.data matches 4 at @s run clone from minecraft:overworld -7958 ~ 10000 -7948 ~ 10053 to switch:game -7958 ~0 10000 strict replace force

scoreboard players add #rg_charly_murder_2018_mod switch.data 1
execute if score #rg_charly_murder_2018_mod switch.data matches 5 in switch:game run kill @e[type=item,x=-7974,y=100,z=10026,distance=..1000]
execute if score #rg_charly_murder_2018_mod switch.data matches 5 run scoreboard players add #rg_charly_murder_2018_y switch.data 1
execute if score #rg_charly_murder_2018_mod switch.data matches 5 run scoreboard players set #rg_charly_murder_2018_mod switch.data 0

kill @s

