
#> switch:maps/survival/competitive_palace/regeneration_on_marker
#
# @within	switch:maps/survival/competitive_palace/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_competitive_palace_y switch.data

execute if score #rg_competitive_palace_mod switch.data matches 0 at @s in switch:game run particle cloud -61 ~0.5 -2003 3 0 38 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 0 at @s run clone from minecraft:overworld -64 ~ -2079 -57 ~ -1927 to switch:game -64 ~0 -2079 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 1 at @s in switch:game run particle cloud -53 ~0.5 -2003 3 0 38 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 1 at @s run clone from minecraft:overworld -56 ~ -2079 -49 ~ -1927 to switch:game -56 ~0 -2079 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 2 at @s in switch:game run particle cloud -44 ~0.5 -2003 4 0 38 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 2 at @s run clone from minecraft:overworld -48 ~ -2079 -40 ~ -1927 to switch:game -48 ~0 -2079 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 3 at @s in switch:game run particle cloud -36 ~0.5 -2003 3 0 38 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 3 at @s run clone from minecraft:overworld -39 ~ -2079 -32 ~ -1927 to switch:game -39 ~0 -2079 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 4 at @s in switch:game run particle cloud -28 ~0.5 -2003 3 0 38 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 4 at @s run clone from minecraft:overworld -31 ~ -2079 -24 ~ -1927 to switch:game -31 ~0 -2079 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 5 at @s in switch:game run particle cloud -20 ~0.5 -2003 3 0 38 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 5 at @s run clone from minecraft:overworld -23 ~ -2079 -16 ~ -1927 to switch:game -23 ~0 -2079 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 6 at @s in switch:game run particle cloud -12 ~0.5 -2003 3 0 38 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 6 at @s run clone from minecraft:overworld -15 ~ -2079 -8 ~ -1927 to switch:game -15 ~0 -2079 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 7 at @s in switch:game run particle cloud -4 ~0.5 -2003 3 0 38 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 7 at @s run clone from minecraft:overworld -7 ~ -2079 0 ~ -1927 to switch:game -7 ~0 -2079 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 8 at @s in switch:game run particle cloud 5 ~0.5 -2003 4 0 38 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 8 at @s run clone from minecraft:overworld 1 ~ -2079 9 ~ -1927 to switch:game 1 ~0 -2079 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 9 at @s in switch:game run particle cloud 13 ~0.5 -2003 3 0 38 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 9 at @s run clone from minecraft:overworld 10 ~ -2079 17 ~ -1927 to switch:game 10 ~0 -2079 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 10 at @s in switch:game run particle cloud 21 ~0.5 -2003 3 0 38 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 10 at @s run clone from minecraft:overworld 18 ~ -2079 25 ~ -1927 to switch:game 18 ~0 -2079 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 11 at @s in switch:game run particle cloud 29 ~0.5 -2003 3 0 38 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 11 at @s run clone from minecraft:overworld 26 ~ -2079 33 ~ -1927 to switch:game 26 ~0 -2079 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 12 at @s in switch:game run particle cloud 37 ~0.5 -2003 3 0 38 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 12 at @s run clone from minecraft:overworld 34 ~ -2079 41 ~ -1927 to switch:game 34 ~0 -2079 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 13 at @s in switch:game run particle cloud 45 ~0.5 -2003 3 0 38 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 13 at @s run clone from minecraft:overworld 42 ~ -2079 49 ~ -1927 to switch:game 42 ~0 -2079 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 14 at @s in switch:game run particle cloud 54 ~0.5 -2003 4 0 38 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 14 at @s run clone from minecraft:overworld 50 ~ -2079 58 ~ -1927 to switch:game 50 ~0 -2079 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 15 at @s in switch:game run particle cloud 62 ~0.5 -2003 3 0 38 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 15 at @s run clone from minecraft:overworld 59 ~ -2079 66 ~ -1927 to switch:game 59 ~0 -2079 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 16 at @s in switch:game run particle cloud 71 ~0.5 -2003 4 0 38 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 16 at @s run clone from minecraft:overworld 67 ~ -2079 75 ~ -1927 to switch:game 67 ~0 -2079 strict replace force

scoreboard players add #rg_competitive_palace_mod switch.data 1
execute if score #rg_competitive_palace_mod switch.data matches 17 in switch:game run kill @e[type=item,x=5,y=64,z=-2003,distance=..1000]
execute if score #rg_competitive_palace_mod switch.data matches 17 run scoreboard players add #rg_competitive_palace_y switch.data 1
execute if score #rg_competitive_palace_mod switch.data matches 17 run scoreboard players set #rg_competitive_palace_mod switch.data 0

kill @s

