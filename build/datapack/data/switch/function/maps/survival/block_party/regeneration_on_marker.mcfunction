
#> switch:maps/survival/block_party/regeneration_on_marker
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:maps/survival/block_party/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_block_party_y switch.data

execute if score #rg_block_party_mod switch.data matches 0 at @s in switch:game run particle cloud 4082 ~0.5 -9953 4 0 23 0 250 force
execute if score #rg_block_party_mod switch.data matches 0 at @s run clone from minecraft:overworld 4078 ~ -10000 4087 ~ -9906 to switch:game 4078 ~0 -10000 strict replace force

execute if score #rg_block_party_mod switch.data matches 1 at @s in switch:game run particle cloud 4093 ~0.5 -9953 5 0 23 0 250 force
execute if score #rg_block_party_mod switch.data matches 1 at @s run clone from minecraft:overworld 4088 ~ -10000 4098 ~ -9906 to switch:game 4088 ~0 -10000 strict replace force

execute if score #rg_block_party_mod switch.data matches 2 at @s in switch:game run particle cloud 4103 ~0.5 -9953 4 0 23 0 250 force
execute if score #rg_block_party_mod switch.data matches 2 at @s run clone from minecraft:overworld 4099 ~ -10000 4108 ~ -9906 to switch:game 4099 ~0 -10000 strict replace force

execute if score #rg_block_party_mod switch.data matches 3 at @s in switch:game run particle cloud 4114 ~0.5 -9953 5 0 23 0 250 force
execute if score #rg_block_party_mod switch.data matches 3 at @s run clone from minecraft:overworld 4109 ~ -10000 4119 ~ -9906 to switch:game 4109 ~0 -10000 strict replace force

execute if score #rg_block_party_mod switch.data matches 4 at @s in switch:game run particle cloud 4124 ~0.5 -9953 4 0 23 0 250 force
execute if score #rg_block_party_mod switch.data matches 4 at @s run clone from minecraft:overworld 4120 ~ -10000 4129 ~ -9906 to switch:game 4120 ~0 -10000 strict replace force

execute if score #rg_block_party_mod switch.data matches 5 at @s in switch:game run particle cloud 4135 ~0.5 -9953 5 0 23 0 250 force
execute if score #rg_block_party_mod switch.data matches 5 at @s run clone from minecraft:overworld 4130 ~ -10000 4140 ~ -9906 to switch:game 4130 ~0 -10000 strict replace force

execute if score #rg_block_party_mod switch.data matches 6 at @s in switch:game run particle cloud 4145 ~0.5 -9953 4 0 23 0 250 force
execute if score #rg_block_party_mod switch.data matches 6 at @s run clone from minecraft:overworld 4141 ~ -10000 4150 ~ -9906 to switch:game 4141 ~0 -10000 strict replace force

execute if score #rg_block_party_mod switch.data matches 7 at @s in switch:game run particle cloud 4156 ~0.5 -9953 5 0 23 0 250 force
execute if score #rg_block_party_mod switch.data matches 7 at @s run clone from minecraft:overworld 4151 ~ -10000 4161 ~ -9906 to switch:game 4151 ~0 -10000 strict replace force

execute if score #rg_block_party_mod switch.data matches 8 at @s in switch:game run particle cloud 4167 ~0.5 -9953 5 0 23 0 250 force
execute if score #rg_block_party_mod switch.data matches 8 at @s run clone from minecraft:overworld 4162 ~ -10000 4172 ~ -9906 to switch:game 4162 ~0 -10000 strict replace force

scoreboard players add #rg_block_party_mod switch.data 1
execute if score #rg_block_party_mod switch.data matches 9 in switch:game run kill @e[type=item,x=4125,y=-63,z=-9953,distance=..1000]
execute if score #rg_block_party_mod switch.data matches 9 run scoreboard players add #rg_block_party_y switch.data 1
execute if score #rg_block_party_mod switch.data matches 9 run scoreboard players set #rg_block_party_mod switch.data 0

kill @s

