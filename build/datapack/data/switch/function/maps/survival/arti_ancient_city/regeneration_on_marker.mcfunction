
#> switch:maps/survival/arti_ancient_city/regeneration_on_marker
#
# @within	switch:maps/survival/arti_ancient_city/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_arti_ancient_city_y switch.data

execute if score #rg_arti_ancient_city_mod switch.data matches 0 at @s in switch:game run particle cloud 2004 ~0.5 -11942 4 0 29 0 250 force
execute if score #rg_arti_ancient_city_mod switch.data matches 0 at @s run clone from minecraft:overworld 2000 ~ -12000 2008 ~ -11883 to switch:game 2000 ~0 -12000 strict replace force

execute if score #rg_arti_ancient_city_mod switch.data matches 1 at @s in switch:game run particle cloud 2013 ~0.5 -11942 4 0 29 0 250 force
execute if score #rg_arti_ancient_city_mod switch.data matches 1 at @s run clone from minecraft:overworld 2009 ~ -12000 2017 ~ -11883 to switch:game 2009 ~0 -12000 strict replace force

execute if score #rg_arti_ancient_city_mod switch.data matches 2 at @s in switch:game run particle cloud 2022 ~0.5 -11942 4 0 29 0 250 force
execute if score #rg_arti_ancient_city_mod switch.data matches 2 at @s run clone from minecraft:overworld 2018 ~ -12000 2027 ~ -11883 to switch:game 2018 ~0 -12000 strict replace force

execute if score #rg_arti_ancient_city_mod switch.data matches 3 at @s in switch:game run particle cloud 2032 ~0.5 -11942 4 0 29 0 250 force
execute if score #rg_arti_ancient_city_mod switch.data matches 3 at @s run clone from minecraft:overworld 2028 ~ -12000 2036 ~ -11883 to switch:game 2028 ~0 -12000 strict replace force

execute if score #rg_arti_ancient_city_mod switch.data matches 4 at @s in switch:game run particle cloud 2041 ~0.5 -11942 4 0 29 0 250 force
execute if score #rg_arti_ancient_city_mod switch.data matches 4 at @s run clone from minecraft:overworld 2037 ~ -12000 2045 ~ -11883 to switch:game 2037 ~0 -12000 strict replace force

execute if score #rg_arti_ancient_city_mod switch.data matches 5 at @s in switch:game run particle cloud 2050 ~0.5 -11942 4 0 29 0 250 force
execute if score #rg_arti_ancient_city_mod switch.data matches 5 at @s run clone from minecraft:overworld 2046 ~ -12000 2055 ~ -11883 to switch:game 2046 ~0 -12000 strict replace force

execute if score #rg_arti_ancient_city_mod switch.data matches 6 at @s in switch:game run particle cloud 2060 ~0.5 -11942 4 0 29 0 250 force
execute if score #rg_arti_ancient_city_mod switch.data matches 6 at @s run clone from minecraft:overworld 2056 ~ -12000 2064 ~ -11883 to switch:game 2056 ~0 -12000 strict replace force

execute if score #rg_arti_ancient_city_mod switch.data matches 7 at @s in switch:game run particle cloud 2069 ~0.5 -11942 4 0 29 0 250 force
execute if score #rg_arti_ancient_city_mod switch.data matches 7 at @s run clone from minecraft:overworld 2065 ~ -12000 2073 ~ -11883 to switch:game 2065 ~0 -12000 strict replace force

execute if score #rg_arti_ancient_city_mod switch.data matches 8 at @s in switch:game run particle cloud 2078 ~0.5 -11942 4 0 29 0 250 force
execute if score #rg_arti_ancient_city_mod switch.data matches 8 at @s run clone from minecraft:overworld 2074 ~ -12000 2082 ~ -11883 to switch:game 2074 ~0 -12000 strict replace force

execute if score #rg_arti_ancient_city_mod switch.data matches 9 at @s in switch:game run particle cloud 2087 ~0.5 -11942 4 0 29 0 250 force
execute if score #rg_arti_ancient_city_mod switch.data matches 9 at @s run clone from minecraft:overworld 2083 ~ -12000 2091 ~ -11883 to switch:game 2083 ~0 -12000 strict replace force

execute if score #rg_arti_ancient_city_mod switch.data matches 10 at @s in switch:game run particle cloud 2096 ~0.5 -11942 4 0 29 0 250 force
execute if score #rg_arti_ancient_city_mod switch.data matches 10 at @s run clone from minecraft:overworld 2092 ~ -12000 2101 ~ -11883 to switch:game 2092 ~0 -12000 strict replace force

execute if score #rg_arti_ancient_city_mod switch.data matches 11 at @s in switch:game run particle cloud 2106 ~0.5 -11942 4 0 29 0 250 force
execute if score #rg_arti_ancient_city_mod switch.data matches 11 at @s run clone from minecraft:overworld 2102 ~ -12000 2111 ~ -11883 to switch:game 2102 ~0 -12000 strict replace force

scoreboard players add #rg_arti_ancient_city_mod switch.data 1
execute if score #rg_arti_ancient_city_mod switch.data matches 12 in switch:game run kill @e[type=item,x=2055,y=100,z=-11941,distance=..1000]
execute if score #rg_arti_ancient_city_mod switch.data matches 12 run scoreboard players add #rg_arti_ancient_city_y switch.data 1
execute if score #rg_arti_ancient_city_mod switch.data matches 12 run scoreboard players set #rg_arti_ancient_city_mod switch.data 0

kill @s

