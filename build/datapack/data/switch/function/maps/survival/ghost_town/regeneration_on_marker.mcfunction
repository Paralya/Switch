
#> switch:maps/survival/ghost_town/regeneration_on_marker
#
# @within	switch:maps/survival/ghost_town/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_ghost_town_y switch.data

execute if score #rg_ghost_town_mod switch.data matches 0 at @s in switch:game run particle cloud -5995 ~0.5 6028 5 0 14 0 250 force
execute if score #rg_ghost_town_mod switch.data matches 0 at @s run clone from minecraft:overworld -6000 ~ 6000 -5989 ~ 6056 to switch:game -6000 ~0 6000 strict replace force

execute if score #rg_ghost_town_mod switch.data matches 1 at @s in switch:game run particle cloud -5983 ~0.5 6028 5 0 14 0 250 force
execute if score #rg_ghost_town_mod switch.data matches 1 at @s run clone from minecraft:overworld -5988 ~ 6000 -5978 ~ 6056 to switch:game -5988 ~0 6000 strict replace force

execute if score #rg_ghost_town_mod switch.data matches 2 at @s in switch:game run particle cloud -5972 ~0.5 6028 5 0 14 0 250 force
execute if score #rg_ghost_town_mod switch.data matches 2 at @s run clone from minecraft:overworld -5977 ~ 6000 -5966 ~ 6056 to switch:game -5977 ~0 6000 strict replace force

execute if score #rg_ghost_town_mod switch.data matches 3 at @s in switch:game run particle cloud -5960 ~0.5 6028 5 0 14 0 250 force
execute if score #rg_ghost_town_mod switch.data matches 3 at @s run clone from minecraft:overworld -5965 ~ 6000 -5954 ~ 6056 to switch:game -5965 ~0 6000 strict replace force

execute if score #rg_ghost_town_mod switch.data matches 4 at @s in switch:game run particle cloud -5948 ~0.5 6028 5 0 14 0 250 force
execute if score #rg_ghost_town_mod switch.data matches 4 at @s run clone from minecraft:overworld -5953 ~ 6000 -5943 ~ 6056 to switch:game -5953 ~0 6000 strict replace force

execute if score #rg_ghost_town_mod switch.data matches 5 at @s in switch:game run particle cloud -5936 ~0.5 6028 6 0 14 0 250 force
execute if score #rg_ghost_town_mod switch.data matches 5 at @s run clone from minecraft:overworld -5942 ~ 6000 -5930 ~ 6056 to switch:game -5942 ~0 6000 strict replace force

scoreboard players add #rg_ghost_town_mod switch.data 1
execute if score #rg_ghost_town_mod switch.data matches 6 in switch:game run kill @e[type=item,x=-5965,y=100,z=6028,distance=..1000]
execute if score #rg_ghost_town_mod switch.data matches 6 run scoreboard players add #rg_ghost_town_y switch.data 1
execute if score #rg_ghost_town_mod switch.data matches 6 run scoreboard players set #rg_ghost_town_mod switch.data 0

kill @s

