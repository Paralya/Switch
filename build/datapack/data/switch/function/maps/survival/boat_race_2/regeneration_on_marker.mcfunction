
#> switch:maps/survival/boat_race_2/regeneration_on_marker
#
# @within	switch:maps/survival/boat_race_2/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_boat_race_2_y switch.data

execute if score #rg_boat_race_2_mod switch.data matches 0 at @s in switch:game run particle cloud -7996 ~0.5 -5939 4 0 30 0 250 force
execute if score #rg_boat_race_2_mod switch.data matches 0 at @s run clone from minecraft:overworld -8000 ~ -6000 -7992 ~ -5877 to switch:game -8000 ~0 -6000 strict replace force

execute if score #rg_boat_race_2_mod switch.data matches 1 at @s in switch:game run particle cloud -7987 ~0.5 -5939 4 0 30 0 250 force
execute if score #rg_boat_race_2_mod switch.data matches 1 at @s run clone from minecraft:overworld -7991 ~ -6000 -7983 ~ -5877 to switch:game -7991 ~0 -6000 strict replace force

execute if score #rg_boat_race_2_mod switch.data matches 2 at @s in switch:game run particle cloud -7978 ~0.5 -5939 4 0 30 0 250 force
execute if score #rg_boat_race_2_mod switch.data matches 2 at @s run clone from minecraft:overworld -7982 ~ -6000 -7974 ~ -5877 to switch:game -7982 ~0 -6000 strict replace force

execute if score #rg_boat_race_2_mod switch.data matches 3 at @s in switch:game run particle cloud -7969 ~0.5 -5939 4 0 30 0 250 force
execute if score #rg_boat_race_2_mod switch.data matches 3 at @s run clone from minecraft:overworld -7973 ~ -6000 -7965 ~ -5877 to switch:game -7973 ~0 -6000 strict replace force

execute if score #rg_boat_race_2_mod switch.data matches 4 at @s in switch:game run particle cloud -7960 ~0.5 -5939 4 0 30 0 250 force
execute if score #rg_boat_race_2_mod switch.data matches 4 at @s run clone from minecraft:overworld -7964 ~ -6000 -7956 ~ -5877 to switch:game -7964 ~0 -6000 strict replace force

execute if score #rg_boat_race_2_mod switch.data matches 5 at @s in switch:game run particle cloud -7951 ~0.5 -5939 4 0 30 0 250 force
execute if score #rg_boat_race_2_mod switch.data matches 5 at @s run clone from minecraft:overworld -7955 ~ -6000 -7947 ~ -5877 to switch:game -7955 ~0 -6000 strict replace force

execute if score #rg_boat_race_2_mod switch.data matches 6 at @s in switch:game run particle cloud -7942 ~0.5 -5939 4 0 30 0 250 force
execute if score #rg_boat_race_2_mod switch.data matches 6 at @s run clone from minecraft:overworld -7946 ~ -6000 -7938 ~ -5877 to switch:game -7946 ~0 -6000 strict replace force

execute if score #rg_boat_race_2_mod switch.data matches 7 at @s in switch:game run particle cloud -7933 ~0.5 -5939 4 0 30 0 250 force
execute if score #rg_boat_race_2_mod switch.data matches 7 at @s run clone from minecraft:overworld -7937 ~ -6000 -7929 ~ -5877 to switch:game -7937 ~0 -6000 strict replace force

execute if score #rg_boat_race_2_mod switch.data matches 8 at @s in switch:game run particle cloud -7924 ~0.5 -5939 4 0 30 0 250 force
execute if score #rg_boat_race_2_mod switch.data matches 8 at @s run clone from minecraft:overworld -7928 ~ -6000 -7920 ~ -5877 to switch:game -7928 ~0 -6000 strict replace force

execute if score #rg_boat_race_2_mod switch.data matches 9 at @s in switch:game run particle cloud -7915 ~0.5 -5939 4 0 30 0 250 force
execute if score #rg_boat_race_2_mod switch.data matches 9 at @s run clone from minecraft:overworld -7919 ~ -6000 -7911 ~ -5877 to switch:game -7919 ~0 -6000 strict replace force

execute if score #rg_boat_race_2_mod switch.data matches 10 at @s in switch:game run particle cloud -7906 ~0.5 -5939 4 0 30 0 250 force
execute if score #rg_boat_race_2_mod switch.data matches 10 at @s run clone from minecraft:overworld -7910 ~ -6000 -7901 ~ -5877 to switch:game -7910 ~0 -6000 strict replace force

scoreboard players add #rg_boat_race_2_mod switch.data 1
execute if score #rg_boat_race_2_mod switch.data matches 11 in switch:game run kill @e[type=item,x=-7950,y=100,z=-5938,distance=..1000]
execute if score #rg_boat_race_2_mod switch.data matches 11 run scoreboard players add #rg_boat_race_2_y switch.data 1
execute if score #rg_boat_race_2_mod switch.data matches 11 run scoreboard players set #rg_boat_race_2_mod switch.data 0

kill @s

