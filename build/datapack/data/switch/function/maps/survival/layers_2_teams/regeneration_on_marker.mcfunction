
#> switch:maps/survival/layers_2_teams/regeneration_on_marker
#
# @within	switch:maps/survival/layers_2_teams/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_layers_2_teams_y switch.data

execute if score #rg_layers_2_teams_mod switch.data matches 0 at @s in switch:game run particle cloud 3 ~0.5 -5969 3 0 15 0 250 force
execute if score #rg_layers_2_teams_mod switch.data matches 0 at @s run clone from minecraft:overworld 0 ~ -6000 6 ~ -5938 to switch:game 0 ~0 -6000 strict replace force

execute if score #rg_layers_2_teams_mod switch.data matches 1 at @s in switch:game run particle cloud 10 ~0.5 -5969 3 0 15 0 250 force
execute if score #rg_layers_2_teams_mod switch.data matches 1 at @s run clone from minecraft:overworld 7 ~ -6000 13 ~ -5938 to switch:game 7 ~0 -6000 strict replace force

execute if score #rg_layers_2_teams_mod switch.data matches 2 at @s in switch:game run particle cloud 17 ~0.5 -5969 3 0 15 0 250 force
execute if score #rg_layers_2_teams_mod switch.data matches 2 at @s run clone from minecraft:overworld 14 ~ -6000 21 ~ -5938 to switch:game 14 ~0 -6000 strict replace force

execute if score #rg_layers_2_teams_mod switch.data matches 3 at @s in switch:game run particle cloud 25 ~0.5 -5969 3 0 15 0 250 force
execute if score #rg_layers_2_teams_mod switch.data matches 3 at @s run clone from minecraft:overworld 22 ~ -6000 28 ~ -5938 to switch:game 22 ~0 -6000 strict replace force

execute if score #rg_layers_2_teams_mod switch.data matches 4 at @s in switch:game run particle cloud 32 ~0.5 -5969 3 0 15 0 250 force
execute if score #rg_layers_2_teams_mod switch.data matches 4 at @s run clone from minecraft:overworld 29 ~ -6000 36 ~ -5938 to switch:game 29 ~0 -6000 strict replace force

scoreboard players add #rg_layers_2_teams_mod switch.data 1
execute if score #rg_layers_2_teams_mod switch.data matches 5 in switch:game run kill @e[type=item,x=18,y=100,z=-5969,distance=..1000]
execute if score #rg_layers_2_teams_mod switch.data matches 5 run scoreboard players add #rg_layers_2_teams_y switch.data 1
execute if score #rg_layers_2_teams_mod switch.data matches 5 run scoreboard players set #rg_layers_2_teams_mod switch.data 0

kill @s

