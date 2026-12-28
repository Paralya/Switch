
#> switch:maps/survival/sheepwars_bonbons/regeneration_on_marker
#
# @within	switch:maps/survival/sheepwars_bonbons/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_sheepwars_bonbons_y switch.data

execute if score #rg_sheepwars_bonbons_mod switch.data matches 0 at @s in switch:game run particle cloud -9996 ~0.5 2057 4 0 28 0 250 force
execute if score #rg_sheepwars_bonbons_mod switch.data matches 0 at @s run clone from minecraft:overworld -10000 ~ 2000 -9992 ~ 2114 to switch:game -10000 ~0 2000 strict replace force

execute if score #rg_sheepwars_bonbons_mod switch.data matches 1 at @s in switch:game run particle cloud -9987 ~0.5 2057 4 0 28 0 250 force
execute if score #rg_sheepwars_bonbons_mod switch.data matches 1 at @s run clone from minecraft:overworld -9991 ~ 2000 -9983 ~ 2114 to switch:game -9991 ~0 2000 strict replace force

execute if score #rg_sheepwars_bonbons_mod switch.data matches 2 at @s in switch:game run particle cloud -9978 ~0.5 2057 4 0 28 0 250 force
execute if score #rg_sheepwars_bonbons_mod switch.data matches 2 at @s run clone from minecraft:overworld -9982 ~ 2000 -9973 ~ 2114 to switch:game -9982 ~0 2000 strict replace force

execute if score #rg_sheepwars_bonbons_mod switch.data matches 3 at @s in switch:game run particle cloud -9968 ~0.5 2057 4 0 28 0 250 force
execute if score #rg_sheepwars_bonbons_mod switch.data matches 3 at @s run clone from minecraft:overworld -9972 ~ 2000 -9964 ~ 2114 to switch:game -9972 ~0 2000 strict replace force

execute if score #rg_sheepwars_bonbons_mod switch.data matches 4 at @s in switch:game run particle cloud -9959 ~0.5 2057 4 0 28 0 250 force
execute if score #rg_sheepwars_bonbons_mod switch.data matches 4 at @s run clone from minecraft:overworld -9963 ~ 2000 -9955 ~ 2114 to switch:game -9963 ~0 2000 strict replace force

execute if score #rg_sheepwars_bonbons_mod switch.data matches 5 at @s in switch:game run particle cloud -9950 ~0.5 2057 4 0 28 0 250 force
execute if score #rg_sheepwars_bonbons_mod switch.data matches 5 at @s run clone from minecraft:overworld -9954 ~ 2000 -9946 ~ 2114 to switch:game -9954 ~0 2000 strict replace force

execute if score #rg_sheepwars_bonbons_mod switch.data matches 6 at @s in switch:game run particle cloud -9941 ~0.5 2057 4 0 28 0 250 force
execute if score #rg_sheepwars_bonbons_mod switch.data matches 6 at @s run clone from minecraft:overworld -9945 ~ 2000 -9936 ~ 2114 to switch:game -9945 ~0 2000 strict replace force

execute if score #rg_sheepwars_bonbons_mod switch.data matches 7 at @s in switch:game run particle cloud -9931 ~0.5 2057 4 0 28 0 250 force
execute if score #rg_sheepwars_bonbons_mod switch.data matches 7 at @s run clone from minecraft:overworld -9935 ~ 2000 -9927 ~ 2114 to switch:game -9935 ~0 2000 strict replace force

execute if score #rg_sheepwars_bonbons_mod switch.data matches 8 at @s in switch:game run particle cloud -9922 ~0.5 2057 4 0 28 0 250 force
execute if score #rg_sheepwars_bonbons_mod switch.data matches 8 at @s run clone from minecraft:overworld -9926 ~ 2000 -9917 ~ 2114 to switch:game -9926 ~0 2000 strict replace force

scoreboard players add #rg_sheepwars_bonbons_mod switch.data 1
execute if score #rg_sheepwars_bonbons_mod switch.data matches 9 in switch:game run kill @e[type=item,x=-9958,y=100,z=2057,distance=..1000]
execute if score #rg_sheepwars_bonbons_mod switch.data matches 9 run scoreboard players add #rg_sheepwars_bonbons_y switch.data 1
execute if score #rg_sheepwars_bonbons_mod switch.data matches 9 run scoreboard players set #rg_sheepwars_bonbons_mod switch.data 0

kill @s

