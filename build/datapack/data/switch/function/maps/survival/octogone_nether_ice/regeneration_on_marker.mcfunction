
#> switch:maps/survival/octogone_nether_ice/regeneration_on_marker
#
# @within	switch:maps/survival/octogone_nether_ice/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_octogone_nether_ice_y switch.data

execute if score #rg_octogone_nether_ice_mod switch.data matches 0 at @s in switch:game run particle cloud 8004 ~0.5 -11960 4 0 20 0 250 force
execute if score #rg_octogone_nether_ice_mod switch.data matches 0 at @s run clone from minecraft:overworld 8000 ~ -12000 8009 ~ -11920 to switch:game 8000 ~0 -12000 strict replace force

execute if score #rg_octogone_nether_ice_mod switch.data matches 1 at @s in switch:game run particle cloud 8014 ~0.5 -11960 4 0 20 0 250 force
execute if score #rg_octogone_nether_ice_mod switch.data matches 1 at @s run clone from minecraft:overworld 8010 ~ -12000 8019 ~ -11920 to switch:game 8010 ~0 -12000 strict replace force

execute if score #rg_octogone_nether_ice_mod switch.data matches 2 at @s in switch:game run particle cloud 8024 ~0.5 -11960 4 0 20 0 250 force
execute if score #rg_octogone_nether_ice_mod switch.data matches 2 at @s run clone from minecraft:overworld 8020 ~ -12000 8029 ~ -11920 to switch:game 8020 ~0 -12000 strict replace force

execute if score #rg_octogone_nether_ice_mod switch.data matches 3 at @s in switch:game run particle cloud 8034 ~0.5 -11960 4 0 20 0 250 force
execute if score #rg_octogone_nether_ice_mod switch.data matches 3 at @s run clone from minecraft:overworld 8030 ~ -12000 8039 ~ -11920 to switch:game 8030 ~0 -12000 strict replace force

execute if score #rg_octogone_nether_ice_mod switch.data matches 4 at @s in switch:game run particle cloud 8044 ~0.5 -11960 4 0 20 0 250 force
execute if score #rg_octogone_nether_ice_mod switch.data matches 4 at @s run clone from minecraft:overworld 8040 ~ -12000 8049 ~ -11920 to switch:game 8040 ~0 -12000 strict replace force

execute if score #rg_octogone_nether_ice_mod switch.data matches 5 at @s in switch:game run particle cloud 8054 ~0.5 -11960 4 0 20 0 250 force
execute if score #rg_octogone_nether_ice_mod switch.data matches 5 at @s run clone from minecraft:overworld 8050 ~ -12000 8059 ~ -11920 to switch:game 8050 ~0 -12000 strict replace force

execute if score #rg_octogone_nether_ice_mod switch.data matches 6 at @s in switch:game run particle cloud 8064 ~0.5 -11960 4 0 20 0 250 force
execute if score #rg_octogone_nether_ice_mod switch.data matches 6 at @s run clone from minecraft:overworld 8060 ~ -12000 8069 ~ -11920 to switch:game 8060 ~0 -12000 strict replace force

execute if score #rg_octogone_nether_ice_mod switch.data matches 7 at @s in switch:game run particle cloud 8075 ~0.5 -11960 5 0 20 0 250 force
execute if score #rg_octogone_nether_ice_mod switch.data matches 7 at @s run clone from minecraft:overworld 8070 ~ -12000 8080 ~ -11920 to switch:game 8070 ~0 -12000 strict replace force

scoreboard players add #rg_octogone_nether_ice_mod switch.data 1
execute if score #rg_octogone_nether_ice_mod switch.data matches 8 in switch:game run kill @e[type=item,x=8040,y=100,z=-11960,distance=..1000]
execute if score #rg_octogone_nether_ice_mod switch.data matches 8 run scoreboard players add #rg_octogone_nether_ice_y switch.data 1
execute if score #rg_octogone_nether_ice_mod switch.data matches 8 run scoreboard players set #rg_octogone_nether_ice_mod switch.data 0

kill @s

