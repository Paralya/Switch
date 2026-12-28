
#> switch:maps/survival/pitchout_1/regeneration_on_marker
#
# @within	switch:maps/survival/pitchout_1/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_pitchout_1_y switch.data

execute if score #rg_pitchout_1_mod switch.data matches 0 at @s in switch:game run particle cloud 2004 ~0.5 50 4 0 25 0 250 force
execute if score #rg_pitchout_1_mod switch.data matches 0 at @s run clone from minecraft:overworld 2000 ~ 0 2009 ~ 100 to switch:game 2000 ~0 0 strict replace force

execute if score #rg_pitchout_1_mod switch.data matches 1 at @s in switch:game run particle cloud 2014 ~0.5 50 4 0 25 0 250 force
execute if score #rg_pitchout_1_mod switch.data matches 1 at @s run clone from minecraft:overworld 2010 ~ 0 2019 ~ 100 to switch:game 2010 ~0 0 strict replace force

execute if score #rg_pitchout_1_mod switch.data matches 2 at @s in switch:game run particle cloud 2024 ~0.5 50 4 0 25 0 250 force
execute if score #rg_pitchout_1_mod switch.data matches 2 at @s run clone from minecraft:overworld 2020 ~ 0 2029 ~ 100 to switch:game 2020 ~0 0 strict replace force

execute if score #rg_pitchout_1_mod switch.data matches 3 at @s in switch:game run particle cloud 2034 ~0.5 50 4 0 25 0 250 force
execute if score #rg_pitchout_1_mod switch.data matches 3 at @s run clone from minecraft:overworld 2030 ~ 0 2039 ~ 100 to switch:game 2030 ~0 0 strict replace force

execute if score #rg_pitchout_1_mod switch.data matches 4 at @s in switch:game run particle cloud 2044 ~0.5 50 4 0 25 0 250 force
execute if score #rg_pitchout_1_mod switch.data matches 4 at @s run clone from minecraft:overworld 2040 ~ 0 2049 ~ 100 to switch:game 2040 ~0 0 strict replace force

execute if score #rg_pitchout_1_mod switch.data matches 5 at @s in switch:game run particle cloud 2054 ~0.5 50 4 0 25 0 250 force
execute if score #rg_pitchout_1_mod switch.data matches 5 at @s run clone from minecraft:overworld 2050 ~ 0 2059 ~ 100 to switch:game 2050 ~0 0 strict replace force

execute if score #rg_pitchout_1_mod switch.data matches 6 at @s in switch:game run particle cloud 2064 ~0.5 50 4 0 25 0 250 force
execute if score #rg_pitchout_1_mod switch.data matches 6 at @s run clone from minecraft:overworld 2060 ~ 0 2069 ~ 100 to switch:game 2060 ~0 0 strict replace force

execute if score #rg_pitchout_1_mod switch.data matches 7 at @s in switch:game run particle cloud 2074 ~0.5 50 4 0 25 0 250 force
execute if score #rg_pitchout_1_mod switch.data matches 7 at @s run clone from minecraft:overworld 2070 ~ 0 2079 ~ 100 to switch:game 2070 ~0 0 strict replace force

execute if score #rg_pitchout_1_mod switch.data matches 8 at @s in switch:game run particle cloud 2084 ~0.5 50 4 0 25 0 250 force
execute if score #rg_pitchout_1_mod switch.data matches 8 at @s run clone from minecraft:overworld 2080 ~ 0 2089 ~ 100 to switch:game 2080 ~0 0 strict replace force

execute if score #rg_pitchout_1_mod switch.data matches 9 at @s in switch:game run particle cloud 2095 ~0.5 50 5 0 25 0 250 force
execute if score #rg_pitchout_1_mod switch.data matches 9 at @s run clone from minecraft:overworld 2090 ~ 0 2100 ~ 100 to switch:game 2090 ~0 0 strict replace force

scoreboard players add #rg_pitchout_1_mod switch.data 1
execute if score #rg_pitchout_1_mod switch.data matches 10 in switch:game run kill @e[type=item,x=2050,y=100,z=50,distance=..1000]
execute if score #rg_pitchout_1_mod switch.data matches 10 run scoreboard players add #rg_pitchout_1_y switch.data 1
execute if score #rg_pitchout_1_mod switch.data matches 10 run scoreboard players set #rg_pitchout_1_mod switch.data 0

kill @s

