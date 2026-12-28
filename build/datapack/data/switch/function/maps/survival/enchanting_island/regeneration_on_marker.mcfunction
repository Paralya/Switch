
#> switch:maps/survival/enchanting_island/regeneration_on_marker
#
# @within	switch:maps/survival/enchanting_island/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_enchanting_island_y switch.data

execute if score #rg_enchanting_island_mod switch.data matches 0 at @s in switch:game run particle cloud 4004 ~0.5 -3970 4 0 15 0 250 force
execute if score #rg_enchanting_island_mod switch.data matches 0 at @s run clone from minecraft:overworld 4000 ~ -4000 4009 ~ -3940 to switch:game 4000 ~0 -4000 strict replace force

execute if score #rg_enchanting_island_mod switch.data matches 1 at @s in switch:game run particle cloud 4014 ~0.5 -3970 4 0 15 0 250 force
execute if score #rg_enchanting_island_mod switch.data matches 1 at @s run clone from minecraft:overworld 4010 ~ -4000 4019 ~ -3940 to switch:game 4010 ~0 -4000 strict replace force

execute if score #rg_enchanting_island_mod switch.data matches 2 at @s in switch:game run particle cloud 4024 ~0.5 -3970 4 0 15 0 250 force
execute if score #rg_enchanting_island_mod switch.data matches 2 at @s run clone from minecraft:overworld 4020 ~ -4000 4029 ~ -3940 to switch:game 4020 ~0 -4000 strict replace force

execute if score #rg_enchanting_island_mod switch.data matches 3 at @s in switch:game run particle cloud 4034 ~0.5 -3970 4 0 15 0 250 force
execute if score #rg_enchanting_island_mod switch.data matches 3 at @s run clone from minecraft:overworld 4030 ~ -4000 4039 ~ -3940 to switch:game 4030 ~0 -4000 strict replace force

execute if score #rg_enchanting_island_mod switch.data matches 4 at @s in switch:game run particle cloud 4044 ~0.5 -3970 4 0 15 0 250 force
execute if score #rg_enchanting_island_mod switch.data matches 4 at @s run clone from minecraft:overworld 4040 ~ -4000 4049 ~ -3940 to switch:game 4040 ~0 -4000 strict replace force

execute if score #rg_enchanting_island_mod switch.data matches 5 at @s in switch:game run particle cloud 4055 ~0.5 -3970 5 0 15 0 250 force
execute if score #rg_enchanting_island_mod switch.data matches 5 at @s run clone from minecraft:overworld 4050 ~ -4000 4060 ~ -3940 to switch:game 4050 ~0 -4000 strict replace force

scoreboard players add #rg_enchanting_island_mod switch.data 1
execute if score #rg_enchanting_island_mod switch.data matches 6 in switch:game run kill @e[type=item,x=4030,y=100,z=-3970,distance=..1000]
execute if score #rg_enchanting_island_mod switch.data matches 6 run scoreboard players add #rg_enchanting_island_y switch.data 1
execute if score #rg_enchanting_island_mod switch.data matches 6 run scoreboard players set #rg_enchanting_island_mod switch.data 0

kill @s

