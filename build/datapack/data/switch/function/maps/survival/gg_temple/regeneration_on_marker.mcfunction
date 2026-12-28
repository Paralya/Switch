
#> switch:maps/survival/gg_temple/regeneration_on_marker
#
# @within	switch:maps/survival/gg_temple/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_gg_temple_y switch.data

execute if score #rg_gg_temple_mod switch.data matches 0 at @s in switch:game run particle cloud 10086 ~0.5 8023 3 0 11 0 250 force
execute if score #rg_gg_temple_mod switch.data matches 0 at @s run clone from minecraft:overworld 10083 ~ 8001 10090 ~ 8046 to switch:game 10083 ~0 8001 strict replace force

execute if score #rg_gg_temple_mod switch.data matches 1 at @s in switch:game run particle cloud 10094 ~0.5 8023 3 0 11 0 250 force
execute if score #rg_gg_temple_mod switch.data matches 1 at @s run clone from minecraft:overworld 10091 ~ 8001 10098 ~ 8046 to switch:game 10091 ~0 8001 strict replace force

execute if score #rg_gg_temple_mod switch.data matches 2 at @s in switch:game run particle cloud 10102 ~0.5 8023 3 0 11 0 250 force
execute if score #rg_gg_temple_mod switch.data matches 2 at @s run clone from minecraft:overworld 10099 ~ 8001 10106 ~ 8046 to switch:game 10099 ~0 8001 strict replace force

execute if score #rg_gg_temple_mod switch.data matches 3 at @s in switch:game run particle cloud 10110 ~0.5 8023 3 0 11 0 250 force
execute if score #rg_gg_temple_mod switch.data matches 3 at @s run clone from minecraft:overworld 10107 ~ 8001 10114 ~ 8046 to switch:game 10107 ~0 8001 strict replace force

execute if score #rg_gg_temple_mod switch.data matches 4 at @s in switch:game run particle cloud 10119 ~0.5 8023 4 0 11 0 250 force
execute if score #rg_gg_temple_mod switch.data matches 4 at @s run clone from minecraft:overworld 10115 ~ 8001 10123 ~ 8046 to switch:game 10115 ~0 8001 strict replace force

scoreboard players add #rg_gg_temple_mod switch.data 1
execute if score #rg_gg_temple_mod switch.data matches 5 in switch:game run kill @e[type=item,x=10103,y=84,z=8023,distance=..1000]
execute if score #rg_gg_temple_mod switch.data matches 5 run scoreboard players add #rg_gg_temple_y switch.data 1
execute if score #rg_gg_temple_mod switch.data matches 5 run scoreboard players set #rg_gg_temple_mod switch.data 0

kill @s

