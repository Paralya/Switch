
#> switch:maps/survival/fireblast_bubulle/regeneration_on_marker
#
# @within	switch:maps/survival/fireblast_bubulle/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_fireblast_bubulle_y switch.data

execute if score #rg_fireblast_bubulle_mod switch.data matches 0 at @s in switch:game run particle cloud 12005 ~0.5 -9963 5 0 18 0 250 force
execute if score #rg_fireblast_bubulle_mod switch.data matches 0 at @s run clone from minecraft:overworld 12000 ~ -10000 12010 ~ -9925 to switch:game 12000 ~0 -10000 strict replace force

execute if score #rg_fireblast_bubulle_mod switch.data matches 1 at @s in switch:game run particle cloud 12015 ~0.5 -9963 4 0 18 0 250 force
execute if score #rg_fireblast_bubulle_mod switch.data matches 1 at @s run clone from minecraft:overworld 12011 ~ -10000 12020 ~ -9925 to switch:game 12011 ~0 -10000 strict replace force

execute if score #rg_fireblast_bubulle_mod switch.data matches 2 at @s in switch:game run particle cloud 12026 ~0.5 -9963 5 0 18 0 250 force
execute if score #rg_fireblast_bubulle_mod switch.data matches 2 at @s run clone from minecraft:overworld 12021 ~ -10000 12031 ~ -9925 to switch:game 12021 ~0 -10000 strict replace force

execute if score #rg_fireblast_bubulle_mod switch.data matches 3 at @s in switch:game run particle cloud 12037 ~0.5 -9963 5 0 18 0 250 force
execute if score #rg_fireblast_bubulle_mod switch.data matches 3 at @s run clone from minecraft:overworld 12032 ~ -10000 12042 ~ -9925 to switch:game 12032 ~0 -10000 strict replace force

execute if score #rg_fireblast_bubulle_mod switch.data matches 4 at @s in switch:game run particle cloud 12048 ~0.5 -9963 5 0 18 0 250 force
execute if score #rg_fireblast_bubulle_mod switch.data matches 4 at @s run clone from minecraft:overworld 12043 ~ -10000 12053 ~ -9925 to switch:game 12043 ~0 -10000 strict replace force

execute if score #rg_fireblast_bubulle_mod switch.data matches 5 at @s in switch:game run particle cloud 12058 ~0.5 -9963 4 0 18 0 250 force
execute if score #rg_fireblast_bubulle_mod switch.data matches 5 at @s run clone from minecraft:overworld 12054 ~ -10000 12063 ~ -9925 to switch:game 12054 ~0 -10000 strict replace force

execute if score #rg_fireblast_bubulle_mod switch.data matches 6 at @s in switch:game run particle cloud 12069 ~0.5 -9963 5 0 18 0 250 force
execute if score #rg_fireblast_bubulle_mod switch.data matches 6 at @s run clone from minecraft:overworld 12064 ~ -10000 12075 ~ -9925 to switch:game 12064 ~0 -10000 strict replace force

scoreboard players add #rg_fireblast_bubulle_mod switch.data 1
execute if score #rg_fireblast_bubulle_mod switch.data matches 7 in switch:game run kill @e[type=item,x=12037,y=100,z=-9962,distance=..1000]
execute if score #rg_fireblast_bubulle_mod switch.data matches 7 run scoreboard players add #rg_fireblast_bubulle_y switch.data 1
execute if score #rg_fireblast_bubulle_mod switch.data matches 7 run scoreboard players set #rg_fireblast_bubulle_mod switch.data 0

kill @s

