
#> switch:maps/survival/sheepwars_ilots/regeneration_on_marker
#
# @within	switch:maps/survival/sheepwars_ilots/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_sheepwars_ilots_y switch.data

execute if score #rg_sheepwars_ilots_mod switch.data matches 0 at @s in switch:game run particle cloud -11997 ~0.5 -1939 3 0 30 0 250 force
execute if score #rg_sheepwars_ilots_mod switch.data matches 0 at @s run clone from minecraft:overworld -12000 ~ -2000 -11993 ~ -1878 to switch:game -12000 ~0 -2000 strict replace force

execute if score #rg_sheepwars_ilots_mod switch.data matches 1 at @s in switch:game run particle cloud -11988 ~0.5 -1939 4 0 30 0 250 force
execute if score #rg_sheepwars_ilots_mod switch.data matches 1 at @s run clone from minecraft:overworld -11992 ~ -2000 -11984 ~ -1878 to switch:game -11992 ~0 -2000 strict replace force

execute if score #rg_sheepwars_ilots_mod switch.data matches 2 at @s in switch:game run particle cloud -11980 ~0.5 -1939 3 0 30 0 250 force
execute if score #rg_sheepwars_ilots_mod switch.data matches 2 at @s run clone from minecraft:overworld -11983 ~ -2000 -11976 ~ -1878 to switch:game -11983 ~0 -2000 strict replace force

execute if score #rg_sheepwars_ilots_mod switch.data matches 3 at @s in switch:game run particle cloud -11972 ~0.5 -1939 3 0 30 0 250 force
execute if score #rg_sheepwars_ilots_mod switch.data matches 3 at @s run clone from minecraft:overworld -11975 ~ -2000 -11968 ~ -1878 to switch:game -11975 ~0 -2000 strict replace force

execute if score #rg_sheepwars_ilots_mod switch.data matches 4 at @s in switch:game run particle cloud -11963 ~0.5 -1939 4 0 30 0 250 force
execute if score #rg_sheepwars_ilots_mod switch.data matches 4 at @s run clone from minecraft:overworld -11967 ~ -2000 -11959 ~ -1878 to switch:game -11967 ~0 -2000 strict replace force

execute if score #rg_sheepwars_ilots_mod switch.data matches 5 at @s in switch:game run particle cloud -11955 ~0.5 -1939 3 0 30 0 250 force
execute if score #rg_sheepwars_ilots_mod switch.data matches 5 at @s run clone from minecraft:overworld -11958 ~ -2000 -11951 ~ -1878 to switch:game -11958 ~0 -2000 strict replace force

execute if score #rg_sheepwars_ilots_mod switch.data matches 6 at @s in switch:game run particle cloud -11946 ~0.5 -1939 4 0 30 0 250 force
execute if score #rg_sheepwars_ilots_mod switch.data matches 6 at @s run clone from minecraft:overworld -11950 ~ -2000 -11942 ~ -1878 to switch:game -11950 ~0 -2000 strict replace force

execute if score #rg_sheepwars_ilots_mod switch.data matches 7 at @s in switch:game run particle cloud -11938 ~0.5 -1939 3 0 30 0 250 force
execute if score #rg_sheepwars_ilots_mod switch.data matches 7 at @s run clone from minecraft:overworld -11941 ~ -2000 -11934 ~ -1878 to switch:game -11941 ~0 -2000 strict replace force

execute if score #rg_sheepwars_ilots_mod switch.data matches 8 at @s in switch:game run particle cloud -11930 ~0.5 -1939 3 0 30 0 250 force
execute if score #rg_sheepwars_ilots_mod switch.data matches 8 at @s run clone from minecraft:overworld -11933 ~ -2000 -11926 ~ -1878 to switch:game -11933 ~0 -2000 strict replace force

execute if score #rg_sheepwars_ilots_mod switch.data matches 9 at @s in switch:game run particle cloud -11921 ~0.5 -1939 4 0 30 0 250 force
execute if score #rg_sheepwars_ilots_mod switch.data matches 9 at @s run clone from minecraft:overworld -11925 ~ -2000 -11917 ~ -1878 to switch:game -11925 ~0 -2000 strict replace force

execute if score #rg_sheepwars_ilots_mod switch.data matches 10 at @s in switch:game run particle cloud -11912 ~0.5 -1939 4 0 30 0 250 force
execute if score #rg_sheepwars_ilots_mod switch.data matches 10 at @s run clone from minecraft:overworld -11916 ~ -2000 -11908 ~ -1878 to switch:game -11916 ~0 -2000 strict replace force

scoreboard players add #rg_sheepwars_ilots_mod switch.data 1
execute if score #rg_sheepwars_ilots_mod switch.data matches 11 in switch:game run kill @e[type=item,x=-11954,y=100,z=-1939,distance=..1000]
execute if score #rg_sheepwars_ilots_mod switch.data matches 11 run scoreboard players add #rg_sheepwars_ilots_y switch.data 1
execute if score #rg_sheepwars_ilots_mod switch.data matches 11 run scoreboard players set #rg_sheepwars_ilots_mod switch.data 0

kill @s

