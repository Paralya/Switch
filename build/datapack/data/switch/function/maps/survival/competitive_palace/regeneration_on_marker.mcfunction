
#> switch:maps/survival/competitive_palace/regeneration_on_marker
#
# @within	switch:maps/survival/competitive_palace/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_competitive_palace_y switch.data

execute if score #rg_competitive_palace_mod switch.data matches 0 at @s in switch:game run particle cloud -56 ~0.5 -2003 8 0 38 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 0 at @s run clone from minecraft:overworld -64 ~ -2079 -47 ~ -1927 to switch:game -64 ~0 -2079 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 1 at @s in switch:game run particle cloud -38 ~0.5 -2003 9 0 38 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 1 at @s run clone from minecraft:overworld -47 ~ -2079 -29 ~ -1927 to switch:game -47 ~0 -2079 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 2 at @s in switch:game run particle cloud -21 ~0.5 -2003 8 0 38 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 2 at @s run clone from minecraft:overworld -29 ~ -2079 -12 ~ -1927 to switch:game -29 ~0 -2079 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 3 at @s in switch:game run particle cloud -3 ~0.5 -2003 9 0 38 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 3 at @s run clone from minecraft:overworld -12 ~ -2079 6 ~ -1927 to switch:game -12 ~0 -2079 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 4 at @s in switch:game run particle cloud 14 ~0.5 -2003 8 0 38 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 4 at @s run clone from minecraft:overworld 6 ~ -2079 23 ~ -1927 to switch:game 6 ~0 -2079 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 5 at @s in switch:game run particle cloud 31 ~0.5 -2003 8 0 38 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 5 at @s run clone from minecraft:overworld 23 ~ -2079 40 ~ -1927 to switch:game 23 ~0 -2079 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 6 at @s in switch:game run particle cloud 49 ~0.5 -2003 9 0 38 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 6 at @s run clone from minecraft:overworld 40 ~ -2079 58 ~ -1927 to switch:game 40 ~0 -2079 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 7 at @s in switch:game run particle cloud 66 ~0.5 -2003 8 0 38 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 7 at @s run clone from minecraft:overworld 58 ~ -2079 75 ~ -1927 to switch:game 58 ~0 -2079 strict replace force

scoreboard players add #rg_competitive_palace_mod switch.data 1
execute if score #rg_competitive_palace_mod switch.data matches 8 in switch:game run kill @e[type=item,x=5,y=64,z=-2003,distance=..1000]
execute if score #rg_competitive_palace_mod switch.data matches 8 run scoreboard players add #rg_competitive_palace_y switch.data 1
execute if score #rg_competitive_palace_mod switch.data matches 8 run scoreboard players set #rg_competitive_palace_mod switch.data 0

kill @s

