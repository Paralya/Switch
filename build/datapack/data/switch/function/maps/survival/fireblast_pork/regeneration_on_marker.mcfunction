
#> switch:maps/survival/fireblast_pork/regeneration_on_marker
#
# @within	switch:maps/survival/fireblast_pork/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_fireblast_pork_y switch.data

execute if score #rg_fireblast_pork_mod switch.data matches 0 at @s in switch:game run particle cloud 12005 ~0.5 -5963 5 0 18 0 250 force
execute if score #rg_fireblast_pork_mod switch.data matches 0 at @s run clone from minecraft:overworld 12000 ~ -6000 12010 ~ -5925 to switch:game 12000 ~0 -6000 strict replace force

execute if score #rg_fireblast_pork_mod switch.data matches 1 at @s in switch:game run particle cloud 12015 ~0.5 -5963 4 0 18 0 250 force
execute if score #rg_fireblast_pork_mod switch.data matches 1 at @s run clone from minecraft:overworld 12011 ~ -6000 12020 ~ -5925 to switch:game 12011 ~0 -6000 strict replace force

execute if score #rg_fireblast_pork_mod switch.data matches 2 at @s in switch:game run particle cloud 12026 ~0.5 -5963 5 0 18 0 250 force
execute if score #rg_fireblast_pork_mod switch.data matches 2 at @s run clone from minecraft:overworld 12021 ~ -6000 12031 ~ -5925 to switch:game 12021 ~0 -6000 strict replace force

execute if score #rg_fireblast_pork_mod switch.data matches 3 at @s in switch:game run particle cloud 12037 ~0.5 -5963 5 0 18 0 250 force
execute if score #rg_fireblast_pork_mod switch.data matches 3 at @s run clone from minecraft:overworld 12032 ~ -6000 12042 ~ -5925 to switch:game 12032 ~0 -6000 strict replace force

execute if score #rg_fireblast_pork_mod switch.data matches 4 at @s in switch:game run particle cloud 12048 ~0.5 -5963 5 0 18 0 250 force
execute if score #rg_fireblast_pork_mod switch.data matches 4 at @s run clone from minecraft:overworld 12043 ~ -6000 12053 ~ -5925 to switch:game 12043 ~0 -6000 strict replace force

execute if score #rg_fireblast_pork_mod switch.data matches 5 at @s in switch:game run particle cloud 12058 ~0.5 -5963 4 0 18 0 250 force
execute if score #rg_fireblast_pork_mod switch.data matches 5 at @s run clone from minecraft:overworld 12054 ~ -6000 12063 ~ -5925 to switch:game 12054 ~0 -6000 strict replace force

execute if score #rg_fireblast_pork_mod switch.data matches 6 at @s in switch:game run particle cloud 12069 ~0.5 -5963 5 0 18 0 250 force
execute if score #rg_fireblast_pork_mod switch.data matches 6 at @s run clone from minecraft:overworld 12064 ~ -6000 12075 ~ -5925 to switch:game 12064 ~0 -6000 strict replace force

scoreboard players add #rg_fireblast_pork_mod switch.data 1
execute if score #rg_fireblast_pork_mod switch.data matches 7 in switch:game run kill @e[type=item,x=12037,y=100,z=-5962,distance=..1000]
execute if score #rg_fireblast_pork_mod switch.data matches 7 run scoreboard players add #rg_fireblast_pork_y switch.data 1
execute if score #rg_fireblast_pork_mod switch.data matches 7 run scoreboard players set #rg_fireblast_pork_mod switch.data 0

kill @s

