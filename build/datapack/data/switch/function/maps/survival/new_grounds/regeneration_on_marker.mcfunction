
#> switch:maps/survival/new_grounds/regeneration_on_marker
#
# @within	switch:maps/survival/new_grounds/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_new_grounds_y switch.data

execute if score #rg_new_grounds_mod switch.data matches 0 at @s in switch:game run particle cloud -5996 ~0.5 46 4 0 23 0 250 force
execute if score #rg_new_grounds_mod switch.data matches 0 at @s run clone from minecraft:overworld -6000 ~ 0 -5991 ~ 93 to switch:game -6000 ~0 0 strict replace force

execute if score #rg_new_grounds_mod switch.data matches 1 at @s in switch:game run particle cloud -5985 ~0.5 46 5 0 23 0 250 force
execute if score #rg_new_grounds_mod switch.data matches 1 at @s run clone from minecraft:overworld -5990 ~ 0 -5980 ~ 93 to switch:game -5990 ~0 0 strict replace force

execute if score #rg_new_grounds_mod switch.data matches 2 at @s in switch:game run particle cloud -5975 ~0.5 46 4 0 23 0 250 force
execute if score #rg_new_grounds_mod switch.data matches 2 at @s run clone from minecraft:overworld -5979 ~ 0 -5970 ~ 93 to switch:game -5979 ~0 0 strict replace force

execute if score #rg_new_grounds_mod switch.data matches 3 at @s in switch:game run particle cloud -5965 ~0.5 46 4 0 23 0 250 force
execute if score #rg_new_grounds_mod switch.data matches 3 at @s run clone from minecraft:overworld -5969 ~ 0 -5960 ~ 93 to switch:game -5969 ~0 0 strict replace force

execute if score #rg_new_grounds_mod switch.data matches 4 at @s in switch:game run particle cloud -5954 ~0.5 46 5 0 23 0 250 force
execute if score #rg_new_grounds_mod switch.data matches 4 at @s run clone from minecraft:overworld -5959 ~ 0 -5949 ~ 93 to switch:game -5959 ~0 0 strict replace force

execute if score #rg_new_grounds_mod switch.data matches 5 at @s in switch:game run particle cloud -5944 ~0.5 46 4 0 23 0 250 force
execute if score #rg_new_grounds_mod switch.data matches 5 at @s run clone from minecraft:overworld -5948 ~ 0 -5939 ~ 93 to switch:game -5948 ~0 0 strict replace force

execute if score #rg_new_grounds_mod switch.data matches 6 at @s in switch:game run particle cloud -5934 ~0.5 46 4 0 23 0 250 force
execute if score #rg_new_grounds_mod switch.data matches 6 at @s run clone from minecraft:overworld -5938 ~ 0 -5929 ~ 93 to switch:game -5938 ~0 0 strict replace force

execute if score #rg_new_grounds_mod switch.data matches 7 at @s in switch:game run particle cloud -5923 ~0.5 46 5 0 23 0 250 force
execute if score #rg_new_grounds_mod switch.data matches 7 at @s run clone from minecraft:overworld -5928 ~ 0 -5918 ~ 93 to switch:game -5928 ~0 0 strict replace force

execute if score #rg_new_grounds_mod switch.data matches 8 at @s in switch:game run particle cloud -5912 ~0.5 46 5 0 23 0 250 force
execute if score #rg_new_grounds_mod switch.data matches 8 at @s run clone from minecraft:overworld -5917 ~ 0 -5907 ~ 93 to switch:game -5917 ~0 0 strict replace force

scoreboard players add #rg_new_grounds_mod switch.data 1
execute if score #rg_new_grounds_mod switch.data matches 9 in switch:game run kill @e[type=item,x=-5953,y=100,z=46,distance=..1000]
execute if score #rg_new_grounds_mod switch.data matches 9 run scoreboard players add #rg_new_grounds_y switch.data 1
execute if score #rg_new_grounds_mod switch.data matches 9 run scoreboard players set #rg_new_grounds_mod switch.data 0

kill @s

