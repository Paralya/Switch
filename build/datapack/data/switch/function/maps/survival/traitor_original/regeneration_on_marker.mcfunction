
#> switch:maps/survival/traitor_original/regeneration_on_marker
#
# @within	switch:maps/survival/traitor_original/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_traitor_original_y switch.data

execute if score #rg_traitor_original_mod switch.data matches 0 at @s in switch:game run particle cloud 2004 ~0.5 2077 4 0 38 0 250 force
execute if score #rg_traitor_original_mod switch.data matches 0 at @s run clone from minecraft:overworld 2000 ~ 2000 2008 ~ 2155 to switch:game 2000 ~0 2000 strict replace force

execute if score #rg_traitor_original_mod switch.data matches 1 at @s in switch:game run particle cloud 2013 ~0.5 2077 4 0 38 0 250 force
execute if score #rg_traitor_original_mod switch.data matches 1 at @s run clone from minecraft:overworld 2009 ~ 2000 2017 ~ 2155 to switch:game 2009 ~0 2000 strict replace force

execute if score #rg_traitor_original_mod switch.data matches 2 at @s in switch:game run particle cloud 2021 ~0.5 2077 3 0 38 0 250 force
execute if score #rg_traitor_original_mod switch.data matches 2 at @s run clone from minecraft:overworld 2018 ~ 2000 2025 ~ 2155 to switch:game 2018 ~0 2000 strict replace force

execute if score #rg_traitor_original_mod switch.data matches 3 at @s in switch:game run particle cloud 2030 ~0.5 2077 4 0 38 0 250 force
execute if score #rg_traitor_original_mod switch.data matches 3 at @s run clone from minecraft:overworld 2026 ~ 2000 2034 ~ 2155 to switch:game 2026 ~0 2000 strict replace force

execute if score #rg_traitor_original_mod switch.data matches 4 at @s in switch:game run particle cloud 2039 ~0.5 2077 4 0 38 0 250 force
execute if score #rg_traitor_original_mod switch.data matches 4 at @s run clone from minecraft:overworld 2035 ~ 2000 2043 ~ 2155 to switch:game 2035 ~0 2000 strict replace force

execute if score #rg_traitor_original_mod switch.data matches 5 at @s in switch:game run particle cloud 2048 ~0.5 2077 4 0 38 0 250 force
execute if score #rg_traitor_original_mod switch.data matches 5 at @s run clone from minecraft:overworld 2044 ~ 2000 2052 ~ 2155 to switch:game 2044 ~0 2000 strict replace force

execute if score #rg_traitor_original_mod switch.data matches 6 at @s in switch:game run particle cloud 2056 ~0.5 2077 3 0 38 0 250 force
execute if score #rg_traitor_original_mod switch.data matches 6 at @s run clone from minecraft:overworld 2053 ~ 2000 2060 ~ 2155 to switch:game 2053 ~0 2000 strict replace force

execute if score #rg_traitor_original_mod switch.data matches 7 at @s in switch:game run particle cloud 2065 ~0.5 2077 4 0 38 0 250 force
execute if score #rg_traitor_original_mod switch.data matches 7 at @s run clone from minecraft:overworld 2061 ~ 2000 2069 ~ 2155 to switch:game 2061 ~0 2000 strict replace force

execute if score #rg_traitor_original_mod switch.data matches 8 at @s in switch:game run particle cloud 2074 ~0.5 2077 4 0 38 0 250 force
execute if score #rg_traitor_original_mod switch.data matches 8 at @s run clone from minecraft:overworld 2070 ~ 2000 2078 ~ 2155 to switch:game 2070 ~0 2000 strict replace force

execute if score #rg_traitor_original_mod switch.data matches 9 at @s in switch:game run particle cloud 2083 ~0.5 2077 4 0 38 0 250 force
execute if score #rg_traitor_original_mod switch.data matches 9 at @s run clone from minecraft:overworld 2079 ~ 2000 2087 ~ 2155 to switch:game 2079 ~0 2000 strict replace force

execute if score #rg_traitor_original_mod switch.data matches 10 at @s in switch:game run particle cloud 2091 ~0.5 2077 3 0 38 0 250 force
execute if score #rg_traitor_original_mod switch.data matches 10 at @s run clone from minecraft:overworld 2088 ~ 2000 2095 ~ 2155 to switch:game 2088 ~0 2000 strict replace force

execute if score #rg_traitor_original_mod switch.data matches 11 at @s in switch:game run particle cloud 2100 ~0.5 2077 4 0 38 0 250 force
execute if score #rg_traitor_original_mod switch.data matches 11 at @s run clone from minecraft:overworld 2096 ~ 2000 2104 ~ 2155 to switch:game 2096 ~0 2000 strict replace force

execute if score #rg_traitor_original_mod switch.data matches 12 at @s in switch:game run particle cloud 2109 ~0.5 2077 4 0 38 0 250 force
execute if score #rg_traitor_original_mod switch.data matches 12 at @s run clone from minecraft:overworld 2105 ~ 2000 2113 ~ 2155 to switch:game 2105 ~0 2000 strict replace force

execute if score #rg_traitor_original_mod switch.data matches 13 at @s in switch:game run particle cloud 2118 ~0.5 2077 4 0 38 0 250 force
execute if score #rg_traitor_original_mod switch.data matches 13 at @s run clone from minecraft:overworld 2114 ~ 2000 2122 ~ 2155 to switch:game 2114 ~0 2000 strict replace force

execute if score #rg_traitor_original_mod switch.data matches 14 at @s in switch:game run particle cloud 2126 ~0.5 2077 3 0 38 0 250 force
execute if score #rg_traitor_original_mod switch.data matches 14 at @s run clone from minecraft:overworld 2123 ~ 2000 2130 ~ 2155 to switch:game 2123 ~0 2000 strict replace force

execute if score #rg_traitor_original_mod switch.data matches 15 at @s in switch:game run particle cloud 2135 ~0.5 2077 4 0 38 0 250 force
execute if score #rg_traitor_original_mod switch.data matches 15 at @s run clone from minecraft:overworld 2131 ~ 2000 2139 ~ 2155 to switch:game 2131 ~0 2000 strict replace force

execute if score #rg_traitor_original_mod switch.data matches 16 at @s in switch:game run particle cloud 2144 ~0.5 2077 4 0 38 0 250 force
execute if score #rg_traitor_original_mod switch.data matches 16 at @s run clone from minecraft:overworld 2140 ~ 2000 2148 ~ 2155 to switch:game 2140 ~0 2000 strict replace force

execute if score #rg_traitor_original_mod switch.data matches 17 at @s in switch:game run particle cloud 2153 ~0.5 2077 4 0 38 0 250 force
execute if score #rg_traitor_original_mod switch.data matches 17 at @s run clone from minecraft:overworld 2149 ~ 2000 2157 ~ 2155 to switch:game 2149 ~0 2000 strict replace force

execute if score #rg_traitor_original_mod switch.data matches 18 at @s in switch:game run particle cloud 2161 ~0.5 2077 3 0 38 0 250 force
execute if score #rg_traitor_original_mod switch.data matches 18 at @s run clone from minecraft:overworld 2158 ~ 2000 2165 ~ 2155 to switch:game 2158 ~0 2000 strict replace force

execute if score #rg_traitor_original_mod switch.data matches 19 at @s in switch:game run particle cloud 2170 ~0.5 2077 4 0 38 0 250 force
execute if score #rg_traitor_original_mod switch.data matches 19 at @s run clone from minecraft:overworld 2166 ~ 2000 2174 ~ 2155 to switch:game 2166 ~0 2000 strict replace force

execute if score #rg_traitor_original_mod switch.data matches 20 at @s in switch:game run particle cloud 2179 ~0.5 2077 4 0 38 0 250 force
execute if score #rg_traitor_original_mod switch.data matches 20 at @s run clone from minecraft:overworld 2175 ~ 2000 2184 ~ 2155 to switch:game 2175 ~0 2000 strict replace force

scoreboard players add #rg_traitor_original_mod switch.data 1
execute if score #rg_traitor_original_mod switch.data matches 21 in switch:game run kill @e[type=item,x=2092,y=100,z=2077,distance=..1000]
execute if score #rg_traitor_original_mod switch.data matches 21 run scoreboard players add #rg_traitor_original_y switch.data 1
execute if score #rg_traitor_original_mod switch.data matches 21 run scoreboard players set #rg_traitor_original_mod switch.data 0

kill @s

