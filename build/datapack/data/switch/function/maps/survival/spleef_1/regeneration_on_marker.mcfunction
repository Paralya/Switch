
#> switch:maps/survival/spleef_1/regeneration_on_marker
#
# @within	switch:maps/survival/spleef_1/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_spleef_1_y switch.data

execute if score #rg_spleef_1_mod switch.data matches 0 at @s in switch:game run particle cloud 2004 ~0.5 -5960 4 0 20 0 250 force
execute if score #rg_spleef_1_mod switch.data matches 0 at @s run clone from minecraft:overworld 2000 ~ -6000 2009 ~ -5920 to switch:game 2000 ~0 -6000 strict replace force

execute if score #rg_spleef_1_mod switch.data matches 1 at @s in switch:game run particle cloud 2014 ~0.5 -5960 4 0 20 0 250 force
execute if score #rg_spleef_1_mod switch.data matches 1 at @s run clone from minecraft:overworld 2010 ~ -6000 2019 ~ -5920 to switch:game 2010 ~0 -6000 strict replace force

execute if score #rg_spleef_1_mod switch.data matches 2 at @s in switch:game run particle cloud 2024 ~0.5 -5960 4 0 20 0 250 force
execute if score #rg_spleef_1_mod switch.data matches 2 at @s run clone from minecraft:overworld 2020 ~ -6000 2029 ~ -5920 to switch:game 2020 ~0 -6000 strict replace force

execute if score #rg_spleef_1_mod switch.data matches 3 at @s in switch:game run particle cloud 2034 ~0.5 -5960 4 0 20 0 250 force
execute if score #rg_spleef_1_mod switch.data matches 3 at @s run clone from minecraft:overworld 2030 ~ -6000 2039 ~ -5920 to switch:game 2030 ~0 -6000 strict replace force

execute if score #rg_spleef_1_mod switch.data matches 4 at @s in switch:game run particle cloud 2044 ~0.5 -5960 4 0 20 0 250 force
execute if score #rg_spleef_1_mod switch.data matches 4 at @s run clone from minecraft:overworld 2040 ~ -6000 2049 ~ -5920 to switch:game 2040 ~0 -6000 strict replace force

execute if score #rg_spleef_1_mod switch.data matches 5 at @s in switch:game run particle cloud 2054 ~0.5 -5960 4 0 20 0 250 force
execute if score #rg_spleef_1_mod switch.data matches 5 at @s run clone from minecraft:overworld 2050 ~ -6000 2059 ~ -5920 to switch:game 2050 ~0 -6000 strict replace force

execute if score #rg_spleef_1_mod switch.data matches 6 at @s in switch:game run particle cloud 2064 ~0.5 -5960 4 0 20 0 250 force
execute if score #rg_spleef_1_mod switch.data matches 6 at @s run clone from minecraft:overworld 2060 ~ -6000 2069 ~ -5920 to switch:game 2060 ~0 -6000 strict replace force

execute if score #rg_spleef_1_mod switch.data matches 7 at @s in switch:game run particle cloud 2075 ~0.5 -5960 5 0 20 0 250 force
execute if score #rg_spleef_1_mod switch.data matches 7 at @s run clone from minecraft:overworld 2070 ~ -6000 2080 ~ -5920 to switch:game 2070 ~0 -6000 strict replace force

scoreboard players add #rg_spleef_1_mod switch.data 1
execute if score #rg_spleef_1_mod switch.data matches 8 in switch:game run kill @e[type=item,x=2040,y=61,z=-5960,distance=..1000]
execute if score #rg_spleef_1_mod switch.data matches 8 run scoreboard players add #rg_spleef_1_y switch.data 1
execute if score #rg_spleef_1_mod switch.data matches 8 run scoreboard players set #rg_spleef_1_mod switch.data 0

kill @s

