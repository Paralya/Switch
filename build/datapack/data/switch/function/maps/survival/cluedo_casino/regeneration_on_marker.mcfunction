
#> switch:maps/survival/cluedo_casino/regeneration_on_marker
#
# @within	switch:maps/survival/cluedo_casino/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_cluedo_casino_y switch.data

execute if score #rg_cluedo_casino_mod switch.data matches 0 at @s in switch:game run particle cloud 6005 ~0.5 -11966 5 0 17 0 250 force
execute if score #rg_cluedo_casino_mod switch.data matches 0 at @s run clone from minecraft:overworld 6000 ~ -12000 6010 ~ -11931 to switch:game 6000 ~0 -12000 strict replace force

execute if score #rg_cluedo_casino_mod switch.data matches 1 at @s in switch:game run particle cloud 6015 ~0.5 -11966 4 0 17 0 250 force
execute if score #rg_cluedo_casino_mod switch.data matches 1 at @s run clone from minecraft:overworld 6011 ~ -12000 6020 ~ -11931 to switch:game 6011 ~0 -12000 strict replace force

execute if score #rg_cluedo_casino_mod switch.data matches 2 at @s in switch:game run particle cloud 6026 ~0.5 -11966 5 0 17 0 250 force
execute if score #rg_cluedo_casino_mod switch.data matches 2 at @s run clone from minecraft:overworld 6021 ~ -12000 6031 ~ -11931 to switch:game 6021 ~0 -12000 strict replace force

execute if score #rg_cluedo_casino_mod switch.data matches 3 at @s in switch:game run particle cloud 6037 ~0.5 -11966 5 0 17 0 250 force
execute if score #rg_cluedo_casino_mod switch.data matches 3 at @s run clone from minecraft:overworld 6032 ~ -12000 6042 ~ -11931 to switch:game 6032 ~0 -12000 strict replace force

execute if score #rg_cluedo_casino_mod switch.data matches 4 at @s in switch:game run particle cloud 6048 ~0.5 -11966 5 0 17 0 250 force
execute if score #rg_cluedo_casino_mod switch.data matches 4 at @s run clone from minecraft:overworld 6043 ~ -12000 6053 ~ -11931 to switch:game 6043 ~0 -12000 strict replace force

execute if score #rg_cluedo_casino_mod switch.data matches 5 at @s in switch:game run particle cloud 6058 ~0.5 -11966 4 0 17 0 250 force
execute if score #rg_cluedo_casino_mod switch.data matches 5 at @s run clone from minecraft:overworld 6054 ~ -12000 6063 ~ -11931 to switch:game 6054 ~0 -12000 strict replace force

execute if score #rg_cluedo_casino_mod switch.data matches 6 at @s in switch:game run particle cloud 6069 ~0.5 -11966 5 0 17 0 250 force
execute if score #rg_cluedo_casino_mod switch.data matches 6 at @s run clone from minecraft:overworld 6064 ~ -12000 6075 ~ -11931 to switch:game 6064 ~0 -12000 strict replace force

scoreboard players add #rg_cluedo_casino_mod switch.data 1
execute if score #rg_cluedo_casino_mod switch.data matches 7 in switch:game run kill @e[type=item,x=6037,y=100,z=-11965,distance=..1000]
execute if score #rg_cluedo_casino_mod switch.data matches 7 run scoreboard players add #rg_cluedo_casino_y switch.data 1
execute if score #rg_cluedo_casino_mod switch.data matches 7 run scoreboard players set #rg_cluedo_casino_mod switch.data 0

kill @s

