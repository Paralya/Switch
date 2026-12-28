
#> switch:maps/survival/mario_circuit/regeneration_on_marker
#
# @within	switch:maps/survival/mario_circuit/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_mario_circuit_y switch.data

execute if score #rg_mario_circuit_mod switch.data matches 0 at @s in switch:game run particle cloud 6945 ~0.5 -5789 4 0 35 0 250 force
execute if score #rg_mario_circuit_mod switch.data matches 0 at @s run clone from minecraft:overworld 6941 ~ -5860 6949 ~ -5718 to switch:game 6941 ~0 -5860 strict replace force

execute if score #rg_mario_circuit_mod switch.data matches 1 at @s in switch:game run particle cloud 6953 ~0.5 -5789 3 0 35 0 250 force
execute if score #rg_mario_circuit_mod switch.data matches 1 at @s run clone from minecraft:overworld 6950 ~ -5860 6957 ~ -5718 to switch:game 6950 ~0 -5860 strict replace force

execute if score #rg_mario_circuit_mod switch.data matches 2 at @s in switch:game run particle cloud 6962 ~0.5 -5789 4 0 35 0 250 force
execute if score #rg_mario_circuit_mod switch.data matches 2 at @s run clone from minecraft:overworld 6958 ~ -5860 6966 ~ -5718 to switch:game 6958 ~0 -5860 strict replace force

execute if score #rg_mario_circuit_mod switch.data matches 3 at @s in switch:game run particle cloud 6971 ~0.5 -5789 4 0 35 0 250 force
execute if score #rg_mario_circuit_mod switch.data matches 3 at @s run clone from minecraft:overworld 6967 ~ -5860 6975 ~ -5718 to switch:game 6967 ~0 -5860 strict replace force

execute if score #rg_mario_circuit_mod switch.data matches 4 at @s in switch:game run particle cloud 6979 ~0.5 -5789 3 0 35 0 250 force
execute if score #rg_mario_circuit_mod switch.data matches 4 at @s run clone from minecraft:overworld 6976 ~ -5860 6983 ~ -5718 to switch:game 6976 ~0 -5860 strict replace force

execute if score #rg_mario_circuit_mod switch.data matches 5 at @s in switch:game run particle cloud 6988 ~0.5 -5789 4 0 35 0 250 force
execute if score #rg_mario_circuit_mod switch.data matches 5 at @s run clone from minecraft:overworld 6984 ~ -5860 6992 ~ -5718 to switch:game 6984 ~0 -5860 strict replace force

execute if score #rg_mario_circuit_mod switch.data matches 6 at @s in switch:game run particle cloud 6997 ~0.5 -5789 4 0 35 0 250 force
execute if score #rg_mario_circuit_mod switch.data matches 6 at @s run clone from minecraft:overworld 6993 ~ -5860 7001 ~ -5718 to switch:game 6993 ~0 -5860 strict replace force

execute if score #rg_mario_circuit_mod switch.data matches 7 at @s in switch:game run particle cloud 7005 ~0.5 -5789 3 0 35 0 250 force
execute if score #rg_mario_circuit_mod switch.data matches 7 at @s run clone from minecraft:overworld 7002 ~ -5860 7009 ~ -5718 to switch:game 7002 ~0 -5860 strict replace force

execute if score #rg_mario_circuit_mod switch.data matches 8 at @s in switch:game run particle cloud 7014 ~0.5 -5789 4 0 35 0 250 force
execute if score #rg_mario_circuit_mod switch.data matches 8 at @s run clone from minecraft:overworld 7010 ~ -5860 7018 ~ -5718 to switch:game 7010 ~0 -5860 strict replace force

execute if score #rg_mario_circuit_mod switch.data matches 9 at @s in switch:game run particle cloud 7022 ~0.5 -5789 3 0 35 0 250 force
execute if score #rg_mario_circuit_mod switch.data matches 9 at @s run clone from minecraft:overworld 7019 ~ -5860 7026 ~ -5718 to switch:game 7019 ~0 -5860 strict replace force

execute if score #rg_mario_circuit_mod switch.data matches 10 at @s in switch:game run particle cloud 7031 ~0.5 -5789 4 0 35 0 250 force
execute if score #rg_mario_circuit_mod switch.data matches 10 at @s run clone from minecraft:overworld 7027 ~ -5860 7035 ~ -5718 to switch:game 7027 ~0 -5860 strict replace force

execute if score #rg_mario_circuit_mod switch.data matches 11 at @s in switch:game run particle cloud 7040 ~0.5 -5789 4 0 35 0 250 force
execute if score #rg_mario_circuit_mod switch.data matches 11 at @s run clone from minecraft:overworld 7036 ~ -5860 7044 ~ -5718 to switch:game 7036 ~0 -5860 strict replace force

execute if score #rg_mario_circuit_mod switch.data matches 12 at @s in switch:game run particle cloud 7048 ~0.5 -5789 3 0 35 0 250 force
execute if score #rg_mario_circuit_mod switch.data matches 12 at @s run clone from minecraft:overworld 7045 ~ -5860 7052 ~ -5718 to switch:game 7045 ~0 -5860 strict replace force

execute if score #rg_mario_circuit_mod switch.data matches 13 at @s in switch:game run particle cloud 7057 ~0.5 -5789 4 0 35 0 250 force
execute if score #rg_mario_circuit_mod switch.data matches 13 at @s run clone from minecraft:overworld 7053 ~ -5860 7061 ~ -5718 to switch:game 7053 ~0 -5860 strict replace force

execute if score #rg_mario_circuit_mod switch.data matches 14 at @s in switch:game run particle cloud 7066 ~0.5 -5789 4 0 35 0 250 force
execute if score #rg_mario_circuit_mod switch.data matches 14 at @s run clone from minecraft:overworld 7062 ~ -5860 7070 ~ -5718 to switch:game 7062 ~0 -5860 strict replace force

execute if score #rg_mario_circuit_mod switch.data matches 15 at @s in switch:game run particle cloud 7074 ~0.5 -5789 3 0 35 0 250 force
execute if score #rg_mario_circuit_mod switch.data matches 15 at @s run clone from minecraft:overworld 7071 ~ -5860 7078 ~ -5718 to switch:game 7071 ~0 -5860 strict replace force

execute if score #rg_mario_circuit_mod switch.data matches 16 at @s in switch:game run particle cloud 7083 ~0.5 -5789 4 0 35 0 250 force
execute if score #rg_mario_circuit_mod switch.data matches 16 at @s run clone from minecraft:overworld 7079 ~ -5860 7088 ~ -5718 to switch:game 7079 ~0 -5860 strict replace force

scoreboard players add #rg_mario_circuit_mod switch.data 1
execute if score #rg_mario_circuit_mod switch.data matches 17 in switch:game run kill @e[type=item,x=7014,y=85,z=-5789,distance=..1000]
execute if score #rg_mario_circuit_mod switch.data matches 17 run scoreboard players add #rg_mario_circuit_y switch.data 1
execute if score #rg_mario_circuit_mod switch.data matches 17 run scoreboard players set #rg_mario_circuit_mod switch.data 0

kill @s

