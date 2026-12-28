
#> switch:maps/survival/slimy_ground/regeneration_on_marker
#
# @within	switch:maps/survival/slimy_ground/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_slimy_ground_y switch.data

execute if score #rg_slimy_ground_mod switch.data matches 0 at @s in switch:game run particle cloud 6004 ~0.5 -7950 4 0 25 0 250 force
execute if score #rg_slimy_ground_mod switch.data matches 0 at @s run clone from minecraft:overworld 6000 ~ -8000 6009 ~ -7900 to switch:game 6000 ~0 -8000 strict replace force

execute if score #rg_slimy_ground_mod switch.data matches 1 at @s in switch:game run particle cloud 6014 ~0.5 -7950 4 0 25 0 250 force
execute if score #rg_slimy_ground_mod switch.data matches 1 at @s run clone from minecraft:overworld 6010 ~ -8000 6019 ~ -7900 to switch:game 6010 ~0 -8000 strict replace force

execute if score #rg_slimy_ground_mod switch.data matches 2 at @s in switch:game run particle cloud 6024 ~0.5 -7950 4 0 25 0 250 force
execute if score #rg_slimy_ground_mod switch.data matches 2 at @s run clone from minecraft:overworld 6020 ~ -8000 6029 ~ -7900 to switch:game 6020 ~0 -8000 strict replace force

execute if score #rg_slimy_ground_mod switch.data matches 3 at @s in switch:game run particle cloud 6034 ~0.5 -7950 4 0 25 0 250 force
execute if score #rg_slimy_ground_mod switch.data matches 3 at @s run clone from minecraft:overworld 6030 ~ -8000 6039 ~ -7900 to switch:game 6030 ~0 -8000 strict replace force

execute if score #rg_slimy_ground_mod switch.data matches 4 at @s in switch:game run particle cloud 6044 ~0.5 -7950 4 0 25 0 250 force
execute if score #rg_slimy_ground_mod switch.data matches 4 at @s run clone from minecraft:overworld 6040 ~ -8000 6049 ~ -7900 to switch:game 6040 ~0 -8000 strict replace force

execute if score #rg_slimy_ground_mod switch.data matches 5 at @s in switch:game run particle cloud 6054 ~0.5 -7950 4 0 25 0 250 force
execute if score #rg_slimy_ground_mod switch.data matches 5 at @s run clone from minecraft:overworld 6050 ~ -8000 6059 ~ -7900 to switch:game 6050 ~0 -8000 strict replace force

execute if score #rg_slimy_ground_mod switch.data matches 6 at @s in switch:game run particle cloud 6064 ~0.5 -7950 4 0 25 0 250 force
execute if score #rg_slimy_ground_mod switch.data matches 6 at @s run clone from minecraft:overworld 6060 ~ -8000 6069 ~ -7900 to switch:game 6060 ~0 -8000 strict replace force

execute if score #rg_slimy_ground_mod switch.data matches 7 at @s in switch:game run particle cloud 6074 ~0.5 -7950 4 0 25 0 250 force
execute if score #rg_slimy_ground_mod switch.data matches 7 at @s run clone from minecraft:overworld 6070 ~ -8000 6079 ~ -7900 to switch:game 6070 ~0 -8000 strict replace force

execute if score #rg_slimy_ground_mod switch.data matches 8 at @s in switch:game run particle cloud 6084 ~0.5 -7950 4 0 25 0 250 force
execute if score #rg_slimy_ground_mod switch.data matches 8 at @s run clone from minecraft:overworld 6080 ~ -8000 6089 ~ -7900 to switch:game 6080 ~0 -8000 strict replace force

execute if score #rg_slimy_ground_mod switch.data matches 9 at @s in switch:game run particle cloud 6095 ~0.5 -7950 5 0 25 0 250 force
execute if score #rg_slimy_ground_mod switch.data matches 9 at @s run clone from minecraft:overworld 6090 ~ -8000 6100 ~ -7900 to switch:game 6090 ~0 -8000 strict replace force

scoreboard players add #rg_slimy_ground_mod switch.data 1
execute if score #rg_slimy_ground_mod switch.data matches 10 in switch:game run kill @e[type=item,x=6050,y=100,z=-7950,distance=..1000]
execute if score #rg_slimy_ground_mod switch.data matches 10 run scoreboard players add #rg_slimy_ground_y switch.data 1
execute if score #rg_slimy_ground_mod switch.data matches 10 run scoreboard players set #rg_slimy_ground_mod switch.data 0

kill @s

