
#> switch:maps/survival/layers_4_teams/regeneration_on_marker
#
# @within	switch:maps/survival/layers_4_teams/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_layers_4_teams_y switch.data

execute if score #rg_layers_4_teams_mod switch.data matches 0 at @s in switch:game run particle cloud -5997 ~0.5 8031 3 0 15 0 250 force
execute if score #rg_layers_4_teams_mod switch.data matches 0 at @s run clone from minecraft:overworld -6000 ~ 8000 -5994 ~ 8062 to switch:game -6000 ~0 8000 strict replace force

execute if score #rg_layers_4_teams_mod switch.data matches 1 at @s in switch:game run particle cloud -5990 ~0.5 8031 3 0 15 0 250 force
execute if score #rg_layers_4_teams_mod switch.data matches 1 at @s run clone from minecraft:overworld -5993 ~ 8000 -5987 ~ 8062 to switch:game -5993 ~0 8000 strict replace force

execute if score #rg_layers_4_teams_mod switch.data matches 2 at @s in switch:game run particle cloud -5983 ~0.5 8031 3 0 15 0 250 force
execute if score #rg_layers_4_teams_mod switch.data matches 2 at @s run clone from minecraft:overworld -5986 ~ 8000 -5979 ~ 8062 to switch:game -5986 ~0 8000 strict replace force

execute if score #rg_layers_4_teams_mod switch.data matches 3 at @s in switch:game run particle cloud -5975 ~0.5 8031 3 0 15 0 250 force
execute if score #rg_layers_4_teams_mod switch.data matches 3 at @s run clone from minecraft:overworld -5978 ~ 8000 -5972 ~ 8062 to switch:game -5978 ~0 8000 strict replace force

execute if score #rg_layers_4_teams_mod switch.data matches 4 at @s in switch:game run particle cloud -5968 ~0.5 8031 3 0 15 0 250 force
execute if score #rg_layers_4_teams_mod switch.data matches 4 at @s run clone from minecraft:overworld -5971 ~ 8000 -5964 ~ 8062 to switch:game -5971 ~0 8000 strict replace force

scoreboard players add #rg_layers_4_teams_mod switch.data 1
execute if score #rg_layers_4_teams_mod switch.data matches 5 in switch:game run kill @e[type=item,x=-5982,y=100,z=8031,distance=..1000]
execute if score #rg_layers_4_teams_mod switch.data matches 5 run scoreboard players add #rg_layers_4_teams_y switch.data 1
execute if score #rg_layers_4_teams_mod switch.data matches 5 run scoreboard players set #rg_layers_4_teams_mod switch.data 0

kill @s

