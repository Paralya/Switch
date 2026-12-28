
#> switch:maps/survival/sheepwars_plateforme/regeneration_on_marker
#
# @within	switch:maps/survival/sheepwars_plateforme/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_sheepwars_plateforme_y switch.data

execute if score #rg_sheepwars_plateforme_mod switch.data matches 0 at @s in switch:game run particle cloud -9995 ~0.5 37 5 0 18 0 250 force
execute if score #rg_sheepwars_plateforme_mod switch.data matches 0 at @s run clone from minecraft:overworld -10000 ~ 0 -9990 ~ 75 to switch:game -10000 ~0 0 strict replace force

execute if score #rg_sheepwars_plateforme_mod switch.data matches 1 at @s in switch:game run particle cloud -9984 ~0.5 37 5 0 18 0 250 force
execute if score #rg_sheepwars_plateforme_mod switch.data matches 1 at @s run clone from minecraft:overworld -9989 ~ 0 -9978 ~ 75 to switch:game -9989 ~0 0 strict replace force

execute if score #rg_sheepwars_plateforme_mod switch.data matches 2 at @s in switch:game run particle cloud -9972 ~0.5 37 5 0 18 0 250 force
execute if score #rg_sheepwars_plateforme_mod switch.data matches 2 at @s run clone from minecraft:overworld -9977 ~ 0 -9967 ~ 75 to switch:game -9977 ~0 0 strict replace force

execute if score #rg_sheepwars_plateforme_mod switch.data matches 3 at @s in switch:game run particle cloud -9961 ~0.5 37 5 0 18 0 250 force
execute if score #rg_sheepwars_plateforme_mod switch.data matches 3 at @s run clone from minecraft:overworld -9966 ~ 0 -9956 ~ 75 to switch:game -9966 ~0 0 strict replace force

execute if score #rg_sheepwars_plateforme_mod switch.data matches 4 at @s in switch:game run particle cloud -9950 ~0.5 37 5 0 18 0 250 force
execute if score #rg_sheepwars_plateforme_mod switch.data matches 4 at @s run clone from minecraft:overworld -9955 ~ 0 -9945 ~ 75 to switch:game -9955 ~0 0 strict replace force

execute if score #rg_sheepwars_plateforme_mod switch.data matches 5 at @s in switch:game run particle cloud -9939 ~0.5 37 5 0 18 0 250 force
execute if score #rg_sheepwars_plateforme_mod switch.data matches 5 at @s run clone from minecraft:overworld -9944 ~ 0 -9933 ~ 75 to switch:game -9944 ~0 0 strict replace force

execute if score #rg_sheepwars_plateforme_mod switch.data matches 6 at @s in switch:game run particle cloud -9927 ~0.5 37 5 0 18 0 250 force
execute if score #rg_sheepwars_plateforme_mod switch.data matches 6 at @s run clone from minecraft:overworld -9932 ~ 0 -9921 ~ 75 to switch:game -9932 ~0 0 strict replace force

scoreboard players add #rg_sheepwars_plateforme_mod switch.data 1
execute if score #rg_sheepwars_plateforme_mod switch.data matches 7 in switch:game run kill @e[type=item,x=-9960,y=100,z=37,distance=..1000]
execute if score #rg_sheepwars_plateforme_mod switch.data matches 7 run scoreboard players add #rg_sheepwars_plateforme_y switch.data 1
execute if score #rg_sheepwars_plateforme_mod switch.data matches 7 run scoreboard players set #rg_sheepwars_plateforme_mod switch.data 0

kill @s

