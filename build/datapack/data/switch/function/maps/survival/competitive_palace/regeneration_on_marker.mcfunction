
#> switch:maps/survival/competitive_palace/regeneration_on_marker
#
# @within	switch:maps/survival/competitive_palace/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_competitive_palace_y switch.data

execute if score #rg_competitive_palace_mod switch.data matches 0 at @s in switch:game run particle cloud -55 ~0.5 -2003 8 0 37 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 0 at @s run clone from minecraft:overworld -63 ~ -2078 -46 ~ -1928 to switch:game -63 ~0 -2078 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 1 at @s in switch:game run particle cloud -38 ~0.5 -2003 8 0 37 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 1 at @s run clone from minecraft:overworld -46 ~ -2078 -29 ~ -1928 to switch:game -46 ~0 -2078 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 2 at @s in switch:game run particle cloud -21 ~0.5 -2003 8 0 37 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 2 at @s run clone from minecraft:overworld -29 ~ -2078 -12 ~ -1928 to switch:game -29 ~0 -2078 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 3 at @s in switch:game run particle cloud -3 ~0.5 -2003 9 0 37 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 3 at @s run clone from minecraft:overworld -12 ~ -2078 6 ~ -1928 to switch:game -12 ~0 -2078 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 4 at @s in switch:game run particle cloud 14 ~0.5 -2003 8 0 37 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 4 at @s run clone from minecraft:overworld 6 ~ -2078 23 ~ -1928 to switch:game 6 ~0 -2078 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 5 at @s in switch:game run particle cloud 31 ~0.5 -2003 8 0 37 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 5 at @s run clone from minecraft:overworld 23 ~ -2078 40 ~ -1928 to switch:game 23 ~0 -2078 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 6 at @s in switch:game run particle cloud 48 ~0.5 -2003 8 0 37 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 6 at @s run clone from minecraft:overworld 40 ~ -2078 57 ~ -1928 to switch:game 40 ~0 -2078 strict replace force

execute if score #rg_competitive_palace_mod switch.data matches 7 at @s in switch:game run particle cloud 65 ~0.5 -2003 8 0 37 0 250 force
execute if score #rg_competitive_palace_mod switch.data matches 7 at @s run clone from minecraft:overworld 57 ~ -2078 74 ~ -1928 to switch:game 57 ~0 -2078 strict replace force

scoreboard players add #rg_competitive_palace_mod switch.data 1
execute if score #rg_competitive_palace_mod switch.data matches 8 in switch:game run kill @e[type=item,x=5,y=65,z=-2003,distance=..1000]
execute if score #rg_competitive_palace_mod switch.data matches 8 run scoreboard players add #rg_competitive_palace_y switch.data 1
execute if score #rg_competitive_palace_mod switch.data matches 8 run scoreboard players set #rg_competitive_palace_mod switch.data 0

kill @s

