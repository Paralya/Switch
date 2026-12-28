
#> switch:maps/survival/void_desert/regeneration_on_marker
#
# @within	switch:maps/survival/void_desert/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_void_desert_y switch.data

execute if score #rg_void_desert_mod switch.data matches 0 at @s in switch:game run particle cloud 2004 ~0.5 8050 4 0 25 0 250 force
execute if score #rg_void_desert_mod switch.data matches 0 at @s run clone from minecraft:overworld 2000 ~ 8000 2009 ~ 8100 to switch:game 2000 ~0 8000 strict replace force

execute if score #rg_void_desert_mod switch.data matches 1 at @s in switch:game run particle cloud 2014 ~0.5 8050 4 0 25 0 250 force
execute if score #rg_void_desert_mod switch.data matches 1 at @s run clone from minecraft:overworld 2010 ~ 8000 2019 ~ 8100 to switch:game 2010 ~0 8000 strict replace force

execute if score #rg_void_desert_mod switch.data matches 2 at @s in switch:game run particle cloud 2024 ~0.5 8050 4 0 25 0 250 force
execute if score #rg_void_desert_mod switch.data matches 2 at @s run clone from minecraft:overworld 2020 ~ 8000 2029 ~ 8100 to switch:game 2020 ~0 8000 strict replace force

execute if score #rg_void_desert_mod switch.data matches 3 at @s in switch:game run particle cloud 2034 ~0.5 8050 4 0 25 0 250 force
execute if score #rg_void_desert_mod switch.data matches 3 at @s run clone from minecraft:overworld 2030 ~ 8000 2039 ~ 8100 to switch:game 2030 ~0 8000 strict replace force

execute if score #rg_void_desert_mod switch.data matches 4 at @s in switch:game run particle cloud 2044 ~0.5 8050 4 0 25 0 250 force
execute if score #rg_void_desert_mod switch.data matches 4 at @s run clone from minecraft:overworld 2040 ~ 8000 2049 ~ 8100 to switch:game 2040 ~0 8000 strict replace force

execute if score #rg_void_desert_mod switch.data matches 5 at @s in switch:game run particle cloud 2054 ~0.5 8050 4 0 25 0 250 force
execute if score #rg_void_desert_mod switch.data matches 5 at @s run clone from minecraft:overworld 2050 ~ 8000 2059 ~ 8100 to switch:game 2050 ~0 8000 strict replace force

execute if score #rg_void_desert_mod switch.data matches 6 at @s in switch:game run particle cloud 2064 ~0.5 8050 4 0 25 0 250 force
execute if score #rg_void_desert_mod switch.data matches 6 at @s run clone from minecraft:overworld 2060 ~ 8000 2069 ~ 8100 to switch:game 2060 ~0 8000 strict replace force

execute if score #rg_void_desert_mod switch.data matches 7 at @s in switch:game run particle cloud 2074 ~0.5 8050 4 0 25 0 250 force
execute if score #rg_void_desert_mod switch.data matches 7 at @s run clone from minecraft:overworld 2070 ~ 8000 2079 ~ 8100 to switch:game 2070 ~0 8000 strict replace force

execute if score #rg_void_desert_mod switch.data matches 8 at @s in switch:game run particle cloud 2084 ~0.5 8050 4 0 25 0 250 force
execute if score #rg_void_desert_mod switch.data matches 8 at @s run clone from minecraft:overworld 2080 ~ 8000 2089 ~ 8100 to switch:game 2080 ~0 8000 strict replace force

execute if score #rg_void_desert_mod switch.data matches 9 at @s in switch:game run particle cloud 2095 ~0.5 8050 5 0 25 0 250 force
execute if score #rg_void_desert_mod switch.data matches 9 at @s run clone from minecraft:overworld 2090 ~ 8000 2100 ~ 8100 to switch:game 2090 ~0 8000 strict replace force

scoreboard players add #rg_void_desert_mod switch.data 1
execute if score #rg_void_desert_mod switch.data matches 10 in switch:game run kill @e[type=item,x=2050,y=100,z=8050,distance=..1000]
execute if score #rg_void_desert_mod switch.data matches 10 run scoreboard players add #rg_void_desert_y switch.data 1
execute if score #rg_void_desert_mod switch.data matches 10 run scoreboard players set #rg_void_desert_mod switch.data 0

kill @s

