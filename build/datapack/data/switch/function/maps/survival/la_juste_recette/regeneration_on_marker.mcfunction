
#> switch:maps/survival/la_juste_recette/regeneration_on_marker
#
# @within	switch:maps/survival/la_juste_recette/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_la_juste_recette_y switch.data

execute if score #rg_la_juste_recette_mod switch.data matches 0 at @s in switch:game run particle cloud 4 ~0.5 -7938 4 0 31 0 250 force
execute if score #rg_la_juste_recette_mod switch.data matches 0 at @s run clone from minecraft:overworld 0 ~ -8000 9 ~ -7876 to switch:game 0 ~0 -8000 strict replace force

execute if score #rg_la_juste_recette_mod switch.data matches 1 at @s in switch:game run particle cloud 14 ~0.5 -7938 4 0 31 0 250 force
execute if score #rg_la_juste_recette_mod switch.data matches 1 at @s run clone from minecraft:overworld 10 ~ -8000 18 ~ -7876 to switch:game 10 ~0 -8000 strict replace force

execute if score #rg_la_juste_recette_mod switch.data matches 2 at @s in switch:game run particle cloud 23 ~0.5 -7938 4 0 31 0 250 force
execute if score #rg_la_juste_recette_mod switch.data matches 2 at @s run clone from minecraft:overworld 19 ~ -8000 28 ~ -7876 to switch:game 19 ~0 -8000 strict replace force

execute if score #rg_la_juste_recette_mod switch.data matches 3 at @s in switch:game run particle cloud 33 ~0.5 -7938 4 0 31 0 250 force
execute if score #rg_la_juste_recette_mod switch.data matches 3 at @s run clone from minecraft:overworld 29 ~ -8000 37 ~ -7876 to switch:game 29 ~0 -8000 strict replace force

execute if score #rg_la_juste_recette_mod switch.data matches 4 at @s in switch:game run particle cloud 42 ~0.5 -7938 4 0 31 0 250 force
execute if score #rg_la_juste_recette_mod switch.data matches 4 at @s run clone from minecraft:overworld 38 ~ -8000 47 ~ -7876 to switch:game 38 ~0 -8000 strict replace force

execute if score #rg_la_juste_recette_mod switch.data matches 5 at @s in switch:game run particle cloud 52 ~0.5 -7938 4 0 31 0 250 force
execute if score #rg_la_juste_recette_mod switch.data matches 5 at @s run clone from minecraft:overworld 48 ~ -8000 56 ~ -7876 to switch:game 48 ~0 -8000 strict replace force

execute if score #rg_la_juste_recette_mod switch.data matches 6 at @s in switch:game run particle cloud 61 ~0.5 -7938 4 0 31 0 250 force
execute if score #rg_la_juste_recette_mod switch.data matches 6 at @s run clone from minecraft:overworld 57 ~ -8000 66 ~ -7876 to switch:game 57 ~0 -8000 strict replace force

execute if score #rg_la_juste_recette_mod switch.data matches 7 at @s in switch:game run particle cloud 71 ~0.5 -7938 4 0 31 0 250 force
execute if score #rg_la_juste_recette_mod switch.data matches 7 at @s run clone from minecraft:overworld 67 ~ -8000 75 ~ -7876 to switch:game 67 ~0 -8000 strict replace force

execute if score #rg_la_juste_recette_mod switch.data matches 8 at @s in switch:game run particle cloud 80 ~0.5 -7938 4 0 31 0 250 force
execute if score #rg_la_juste_recette_mod switch.data matches 8 at @s run clone from minecraft:overworld 76 ~ -8000 85 ~ -7876 to switch:game 76 ~0 -8000 strict replace force

execute if score #rg_la_juste_recette_mod switch.data matches 9 at @s in switch:game run particle cloud 90 ~0.5 -7938 4 0 31 0 250 force
execute if score #rg_la_juste_recette_mod switch.data matches 9 at @s run clone from minecraft:overworld 86 ~ -8000 94 ~ -7876 to switch:game 86 ~0 -8000 strict replace force

execute if score #rg_la_juste_recette_mod switch.data matches 10 at @s in switch:game run particle cloud 99 ~0.5 -7938 4 0 31 0 250 force
execute if score #rg_la_juste_recette_mod switch.data matches 10 at @s run clone from minecraft:overworld 95 ~ -8000 104 ~ -7876 to switch:game 95 ~0 -8000 strict replace force

execute if score #rg_la_juste_recette_mod switch.data matches 11 at @s in switch:game run particle cloud 109 ~0.5 -7938 4 0 31 0 250 force
execute if score #rg_la_juste_recette_mod switch.data matches 11 at @s run clone from minecraft:overworld 105 ~ -8000 113 ~ -7876 to switch:game 105 ~0 -8000 strict replace force

execute if score #rg_la_juste_recette_mod switch.data matches 12 at @s in switch:game run particle cloud 119 ~0.5 -7938 5 0 31 0 250 force
execute if score #rg_la_juste_recette_mod switch.data matches 12 at @s run clone from minecraft:overworld 114 ~ -8000 124 ~ -7876 to switch:game 114 ~0 -8000 strict replace force

scoreboard players add #rg_la_juste_recette_mod switch.data 1
execute if score #rg_la_juste_recette_mod switch.data matches 13 in switch:game run kill @e[type=item,x=62,y=100,z=-7938,distance=..1000]
execute if score #rg_la_juste_recette_mod switch.data matches 13 run scoreboard players add #rg_la_juste_recette_y switch.data 1
execute if score #rg_la_juste_recette_mod switch.data matches 13 run scoreboard players set #rg_la_juste_recette_mod switch.data 0

kill @s

