
#> switch:maps/survival/fast_circuit/regeneration_on_marker
#
# @within	switch:maps/survival/fast_circuit/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_fast_circuit_y switch.data

execute if score #rg_fast_circuit_mod switch.data matches 0 at @s in switch:game run particle cloud 6719 ~0.5 -5790 3 0 32 0 250 force
execute if score #rg_fast_circuit_mod switch.data matches 0 at @s run clone from minecraft:overworld 6716 ~ -5854 6723 ~ -5726 to switch:game 6716 ~0 -5854 strict replace force

execute if score #rg_fast_circuit_mod switch.data matches 1 at @s in switch:game run particle cloud 6727 ~0.5 -5790 3 0 32 0 250 force
execute if score #rg_fast_circuit_mod switch.data matches 1 at @s run clone from minecraft:overworld 6724 ~ -5854 6730 ~ -5726 to switch:game 6724 ~0 -5854 strict replace force

execute if score #rg_fast_circuit_mod switch.data matches 2 at @s in switch:game run particle cloud 6734 ~0.5 -5790 3 0 32 0 250 force
execute if score #rg_fast_circuit_mod switch.data matches 2 at @s run clone from minecraft:overworld 6731 ~ -5854 6738 ~ -5726 to switch:game 6731 ~0 -5854 strict replace force

execute if score #rg_fast_circuit_mod switch.data matches 3 at @s in switch:game run particle cloud 6742 ~0.5 -5790 3 0 32 0 250 force
execute if score #rg_fast_circuit_mod switch.data matches 3 at @s run clone from minecraft:overworld 6739 ~ -5854 6746 ~ -5726 to switch:game 6739 ~0 -5854 strict replace force

execute if score #rg_fast_circuit_mod switch.data matches 4 at @s in switch:game run particle cloud 6750 ~0.5 -5790 3 0 32 0 250 force
execute if score #rg_fast_circuit_mod switch.data matches 4 at @s run clone from minecraft:overworld 6747 ~ -5854 6753 ~ -5726 to switch:game 6747 ~0 -5854 strict replace force

execute if score #rg_fast_circuit_mod switch.data matches 5 at @s in switch:game run particle cloud 6757 ~0.5 -5790 3 0 32 0 250 force
execute if score #rg_fast_circuit_mod switch.data matches 5 at @s run clone from minecraft:overworld 6754 ~ -5854 6761 ~ -5726 to switch:game 6754 ~0 -5854 strict replace force

execute if score #rg_fast_circuit_mod switch.data matches 6 at @s in switch:game run particle cloud 6765 ~0.5 -5790 3 0 32 0 250 force
execute if score #rg_fast_circuit_mod switch.data matches 6 at @s run clone from minecraft:overworld 6762 ~ -5854 6769 ~ -5726 to switch:game 6762 ~0 -5854 strict replace force

execute if score #rg_fast_circuit_mod switch.data matches 7 at @s in switch:game run particle cloud 6773 ~0.5 -5790 3 0 32 0 250 force
execute if score #rg_fast_circuit_mod switch.data matches 7 at @s run clone from minecraft:overworld 6770 ~ -5854 6777 ~ -5726 to switch:game 6770 ~0 -5854 strict replace force

execute if score #rg_fast_circuit_mod switch.data matches 8 at @s in switch:game run particle cloud 6781 ~0.5 -5790 3 0 32 0 250 force
execute if score #rg_fast_circuit_mod switch.data matches 8 at @s run clone from minecraft:overworld 6778 ~ -5854 6784 ~ -5726 to switch:game 6778 ~0 -5854 strict replace force

execute if score #rg_fast_circuit_mod switch.data matches 9 at @s in switch:game run particle cloud 6789 ~0.5 -5790 4 0 32 0 250 force
execute if score #rg_fast_circuit_mod switch.data matches 9 at @s run clone from minecraft:overworld 6785 ~ -5854 6793 ~ -5726 to switch:game 6785 ~0 -5854 strict replace force

scoreboard players add #rg_fast_circuit_mod switch.data 1
execute if score #rg_fast_circuit_mod switch.data matches 10 in switch:game run kill @e[type=item,x=6754,y=85,z=-5790,distance=..1000]
execute if score #rg_fast_circuit_mod switch.data matches 10 run scoreboard players add #rg_fast_circuit_y switch.data 1
execute if score #rg_fast_circuit_mod switch.data matches 10 run scoreboard players set #rg_fast_circuit_mod switch.data 0

kill @s

