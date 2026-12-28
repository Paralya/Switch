
#> switch:maps/survival/floating_island/regeneration_on_marker
#
# @within	switch:maps/survival/floating_island/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_floating_island_y switch.data

execute if score #rg_floating_island_mod switch.data matches 0 at @s in switch:game run particle cloud -7995 ~0.5 38 5 0 19 0 250 force
execute if score #rg_floating_island_mod switch.data matches 0 at @s run clone from minecraft:overworld -8000 ~ 0 -7990 ~ 76 to switch:game -8000 ~0 0 strict replace force

execute if score #rg_floating_island_mod switch.data matches 1 at @s in switch:game run particle cloud -7984 ~0.5 38 5 0 19 0 250 force
execute if score #rg_floating_island_mod switch.data matches 1 at @s run clone from minecraft:overworld -7989 ~ 0 -7979 ~ 76 to switch:game -7989 ~0 0 strict replace force

execute if score #rg_floating_island_mod switch.data matches 2 at @s in switch:game run particle cloud -7973 ~0.5 38 5 0 19 0 250 force
execute if score #rg_floating_island_mod switch.data matches 2 at @s run clone from minecraft:overworld -7978 ~ 0 -7968 ~ 76 to switch:game -7978 ~0 0 strict replace force

execute if score #rg_floating_island_mod switch.data matches 3 at @s in switch:game run particle cloud -7963 ~0.5 38 4 0 19 0 250 force
execute if score #rg_floating_island_mod switch.data matches 3 at @s run clone from minecraft:overworld -7967 ~ 0 -7958 ~ 76 to switch:game -7967 ~0 0 strict replace force

execute if score #rg_floating_island_mod switch.data matches 4 at @s in switch:game run particle cloud -7952 ~0.5 38 5 0 19 0 250 force
execute if score #rg_floating_island_mod switch.data matches 4 at @s run clone from minecraft:overworld -7957 ~ 0 -7947 ~ 76 to switch:game -7957 ~0 0 strict replace force

execute if score #rg_floating_island_mod switch.data matches 5 at @s in switch:game run particle cloud -7941 ~0.5 38 5 0 19 0 250 force
execute if score #rg_floating_island_mod switch.data matches 5 at @s run clone from minecraft:overworld -7946 ~ 0 -7936 ~ 76 to switch:game -7946 ~0 0 strict replace force

execute if score #rg_floating_island_mod switch.data matches 6 at @s in switch:game run particle cloud -7930 ~0.5 38 5 0 19 0 250 force
execute if score #rg_floating_island_mod switch.data matches 6 at @s run clone from minecraft:overworld -7935 ~ 0 -7924 ~ 76 to switch:game -7935 ~0 0 strict replace force

scoreboard players add #rg_floating_island_mod switch.data 1
execute if score #rg_floating_island_mod switch.data matches 7 in switch:game run kill @e[type=item,x=-7962,y=100,z=38,distance=..1000]
execute if score #rg_floating_island_mod switch.data matches 7 run scoreboard players add #rg_floating_island_y switch.data 1
execute if score #rg_floating_island_mod switch.data matches 7 run scoreboard players set #rg_floating_island_mod switch.data 0

kill @s

