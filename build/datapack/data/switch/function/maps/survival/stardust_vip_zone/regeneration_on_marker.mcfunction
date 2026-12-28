
#> switch:maps/survival/stardust_vip_zone/regeneration_on_marker
#
# @within	switch:maps/survival/stardust_vip_zone/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_stardust_vip_zone_y switch.data

execute if score #rg_stardust_vip_zone_mod switch.data matches 0 at @s in switch:game run particle cloud 5 ~0.5 -9958 5 0 21 0 250 force
execute if score #rg_stardust_vip_zone_mod switch.data matches 0 at @s run clone from minecraft:overworld 0 ~ -10000 10 ~ -9915 to switch:game 0 ~0 -10000 strict replace force

execute if score #rg_stardust_vip_zone_mod switch.data matches 1 at @s in switch:game run particle cloud 16 ~0.5 -9958 5 0 21 0 250 force
execute if score #rg_stardust_vip_zone_mod switch.data matches 1 at @s run clone from minecraft:overworld 11 ~ -10000 22 ~ -9915 to switch:game 11 ~0 -10000 strict replace force

execute if score #rg_stardust_vip_zone_mod switch.data matches 2 at @s in switch:game run particle cloud 28 ~0.5 -9958 5 0 21 0 250 force
execute if score #rg_stardust_vip_zone_mod switch.data matches 2 at @s run clone from minecraft:overworld 23 ~ -10000 33 ~ -9915 to switch:game 23 ~0 -10000 strict replace force

execute if score #rg_stardust_vip_zone_mod switch.data matches 3 at @s in switch:game run particle cloud 39 ~0.5 -9958 5 0 21 0 250 force
execute if score #rg_stardust_vip_zone_mod switch.data matches 3 at @s run clone from minecraft:overworld 34 ~ -10000 44 ~ -9915 to switch:game 34 ~0 -10000 strict replace force

execute if score #rg_stardust_vip_zone_mod switch.data matches 4 at @s in switch:game run particle cloud 50 ~0.5 -9958 5 0 21 0 250 force
execute if score #rg_stardust_vip_zone_mod switch.data matches 4 at @s run clone from minecraft:overworld 45 ~ -10000 55 ~ -9915 to switch:game 45 ~0 -10000 strict replace force

execute if score #rg_stardust_vip_zone_mod switch.data matches 5 at @s in switch:game run particle cloud 61 ~0.5 -9958 5 0 21 0 250 force
execute if score #rg_stardust_vip_zone_mod switch.data matches 5 at @s run clone from minecraft:overworld 56 ~ -10000 67 ~ -9915 to switch:game 56 ~0 -10000 strict replace force

execute if score #rg_stardust_vip_zone_mod switch.data matches 6 at @s in switch:game run particle cloud 73 ~0.5 -9958 5 0 21 0 250 force
execute if score #rg_stardust_vip_zone_mod switch.data matches 6 at @s run clone from minecraft:overworld 68 ~ -10000 78 ~ -9915 to switch:game 68 ~0 -10000 strict replace force

execute if score #rg_stardust_vip_zone_mod switch.data matches 7 at @s in switch:game run particle cloud 84 ~0.5 -9958 5 0 21 0 250 force
execute if score #rg_stardust_vip_zone_mod switch.data matches 7 at @s run clone from minecraft:overworld 79 ~ -10000 89 ~ -9915 to switch:game 79 ~0 -10000 strict replace force

execute if score #rg_stardust_vip_zone_mod switch.data matches 8 at @s in switch:game run particle cloud 95 ~0.5 -9958 5 0 21 0 250 force
execute if score #rg_stardust_vip_zone_mod switch.data matches 8 at @s run clone from minecraft:overworld 90 ~ -10000 101 ~ -9915 to switch:game 90 ~0 -10000 strict replace force

execute if score #rg_stardust_vip_zone_mod switch.data matches 9 at @s in switch:game run particle cloud 107 ~0.5 -9958 5 0 21 0 250 force
execute if score #rg_stardust_vip_zone_mod switch.data matches 9 at @s run clone from minecraft:overworld 102 ~ -10000 113 ~ -9915 to switch:game 102 ~0 -10000 strict replace force

scoreboard players add #rg_stardust_vip_zone_mod switch.data 1
execute if score #rg_stardust_vip_zone_mod switch.data matches 10 in switch:game run kill @e[type=item,x=56,y=100,z=-9957,distance=..1000]
execute if score #rg_stardust_vip_zone_mod switch.data matches 10 run scoreboard players add #rg_stardust_vip_zone_y switch.data 1
execute if score #rg_stardust_vip_zone_mod switch.data matches 10 run scoreboard players set #rg_stardust_vip_zone_mod switch.data 0

kill @s

