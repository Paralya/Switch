
#> switch:maps/survival/rainbow_road/regeneration_on_marker
#
# @within	switch:maps/survival/rainbow_road/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_rainbow_road_y switch.data

execute if score #rg_rainbow_road_mod switch.data matches 0 at @s in switch:game run particle cloud -5996 ~0.5 -5932 4 0 34 0 250 force
execute if score #rg_rainbow_road_mod switch.data matches 0 at @s run clone from minecraft:overworld -6000 ~ -6000 -5992 ~ -5863 to switch:game -6000 ~0 -6000 strict replace force

execute if score #rg_rainbow_road_mod switch.data matches 1 at @s in switch:game run particle cloud -5988 ~0.5 -5932 3 0 34 0 250 force
execute if score #rg_rainbow_road_mod switch.data matches 1 at @s run clone from minecraft:overworld -5991 ~ -6000 -5984 ~ -5863 to switch:game -5991 ~0 -6000 strict replace force

execute if score #rg_rainbow_road_mod switch.data matches 2 at @s in switch:game run particle cloud -5979 ~0.5 -5932 4 0 34 0 250 force
execute if score #rg_rainbow_road_mod switch.data matches 2 at @s run clone from minecraft:overworld -5983 ~ -6000 -5975 ~ -5863 to switch:game -5983 ~0 -6000 strict replace force

execute if score #rg_rainbow_road_mod switch.data matches 3 at @s in switch:game run particle cloud -5970 ~0.5 -5932 4 0 34 0 250 force
execute if score #rg_rainbow_road_mod switch.data matches 3 at @s run clone from minecraft:overworld -5974 ~ -6000 -5966 ~ -5863 to switch:game -5974 ~0 -6000 strict replace force

execute if score #rg_rainbow_road_mod switch.data matches 4 at @s in switch:game run particle cloud -5961 ~0.5 -5932 4 0 34 0 250 force
execute if score #rg_rainbow_road_mod switch.data matches 4 at @s run clone from minecraft:overworld -5965 ~ -6000 -5957 ~ -5863 to switch:game -5965 ~0 -6000 strict replace force

execute if score #rg_rainbow_road_mod switch.data matches 5 at @s in switch:game run particle cloud -5953 ~0.5 -5932 3 0 34 0 250 force
execute if score #rg_rainbow_road_mod switch.data matches 5 at @s run clone from minecraft:overworld -5956 ~ -6000 -5949 ~ -5863 to switch:game -5956 ~0 -6000 strict replace force

execute if score #rg_rainbow_road_mod switch.data matches 6 at @s in switch:game run particle cloud -5944 ~0.5 -5932 4 0 34 0 250 force
execute if score #rg_rainbow_road_mod switch.data matches 6 at @s run clone from minecraft:overworld -5948 ~ -6000 -5940 ~ -5863 to switch:game -5948 ~0 -6000 strict replace force

execute if score #rg_rainbow_road_mod switch.data matches 7 at @s in switch:game run particle cloud -5935 ~0.5 -5932 4 0 34 0 250 force
execute if score #rg_rainbow_road_mod switch.data matches 7 at @s run clone from minecraft:overworld -5939 ~ -6000 -5931 ~ -5863 to switch:game -5939 ~0 -6000 strict replace force

execute if score #rg_rainbow_road_mod switch.data matches 8 at @s in switch:game run particle cloud -5927 ~0.5 -5932 3 0 34 0 250 force
execute if score #rg_rainbow_road_mod switch.data matches 8 at @s run clone from minecraft:overworld -5930 ~ -6000 -5923 ~ -5863 to switch:game -5930 ~0 -6000 strict replace force

execute if score #rg_rainbow_road_mod switch.data matches 9 at @s in switch:game run particle cloud -5918 ~0.5 -5932 4 0 34 0 250 force
execute if score #rg_rainbow_road_mod switch.data matches 9 at @s run clone from minecraft:overworld -5922 ~ -6000 -5914 ~ -5863 to switch:game -5922 ~0 -6000 strict replace force

execute if score #rg_rainbow_road_mod switch.data matches 10 at @s in switch:game run particle cloud -5909 ~0.5 -5932 4 0 34 0 250 force
execute if score #rg_rainbow_road_mod switch.data matches 10 at @s run clone from minecraft:overworld -5913 ~ -6000 -5905 ~ -5863 to switch:game -5913 ~0 -6000 strict replace force

execute if score #rg_rainbow_road_mod switch.data matches 11 at @s in switch:game run particle cloud -5900 ~0.5 -5932 4 0 34 0 250 force
execute if score #rg_rainbow_road_mod switch.data matches 11 at @s run clone from minecraft:overworld -5904 ~ -6000 -5896 ~ -5863 to switch:game -5904 ~0 -6000 strict replace force

execute if score #rg_rainbow_road_mod switch.data matches 12 at @s in switch:game run particle cloud -5892 ~0.5 -5932 3 0 34 0 250 force
execute if score #rg_rainbow_road_mod switch.data matches 12 at @s run clone from minecraft:overworld -5895 ~ -6000 -5888 ~ -5863 to switch:game -5895 ~0 -6000 strict replace force

execute if score #rg_rainbow_road_mod switch.data matches 13 at @s in switch:game run particle cloud -5883 ~0.5 -5932 4 0 34 0 250 force
execute if score #rg_rainbow_road_mod switch.data matches 13 at @s run clone from minecraft:overworld -5887 ~ -6000 -5878 ~ -5863 to switch:game -5887 ~0 -6000 strict replace force

scoreboard players add #rg_rainbow_road_mod switch.data 1
execute if score #rg_rainbow_road_mod switch.data matches 14 in switch:game run kill @e[type=item,x=-5939,y=100,z=-5931,distance=..1000]
execute if score #rg_rainbow_road_mod switch.data matches 14 run scoreboard players add #rg_rainbow_road_y switch.data 1
execute if score #rg_rainbow_road_mod switch.data matches 14 run scoreboard players set #rg_rainbow_road_mod switch.data 0

kill @s

