
#> switch:maps/survival/fast_circuit/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/fast_circuit/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_fast_circuit switch.data 1
execute if score #rg_fast_circuit switch.data matches 1 run data modify storage switch:maps to_regenerate.fast_circuit set value 2b
execute if score #rg_fast_circuit switch.data matches 1 in minecraft:overworld run forceload add 6716 -5854 6723 -5726
execute if score #rg_fast_circuit switch.data matches 1 in switch:game run forceload add 6716 -5854 6723 -5726
execute if score #rg_fast_circuit switch.data matches 1 in minecraft:overworld run forceload add 6724 -5854 6730 -5726
execute if score #rg_fast_circuit switch.data matches 1 in switch:game run forceload add 6724 -5854 6730 -5726
execute if score #rg_fast_circuit switch.data matches 1 in minecraft:overworld run forceload add 6731 -5854 6738 -5726
execute if score #rg_fast_circuit switch.data matches 1 in switch:game run forceload add 6731 -5854 6738 -5726
execute if score #rg_fast_circuit switch.data matches 1 in minecraft:overworld run forceload add 6739 -5854 6746 -5726
execute if score #rg_fast_circuit switch.data matches 1 in switch:game run forceload add 6739 -5854 6746 -5726
execute if score #rg_fast_circuit switch.data matches 1 in minecraft:overworld run forceload add 6747 -5854 6753 -5726
execute if score #rg_fast_circuit switch.data matches 1 in switch:game run forceload add 6747 -5854 6753 -5726
execute if score #rg_fast_circuit switch.data matches 1 in minecraft:overworld run forceload add 6754 -5854 6761 -5726
execute if score #rg_fast_circuit switch.data matches 1 in switch:game run forceload add 6754 -5854 6761 -5726
execute if score #rg_fast_circuit switch.data matches 1 in minecraft:overworld run forceload add 6762 -5854 6769 -5726
execute if score #rg_fast_circuit switch.data matches 1 in switch:game run forceload add 6762 -5854 6769 -5726
execute if score #rg_fast_circuit switch.data matches 1 in minecraft:overworld run forceload add 6770 -5854 6777 -5726
execute if score #rg_fast_circuit switch.data matches 1 in switch:game run forceload add 6770 -5854 6777 -5726
execute if score #rg_fast_circuit switch.data matches 1 in minecraft:overworld run forceload add 6778 -5854 6784 -5726
execute if score #rg_fast_circuit switch.data matches 1 in switch:game run forceload add 6778 -5854 6784 -5726
execute if score #rg_fast_circuit switch.data matches 1 in minecraft:overworld run forceload add 6785 -5854 6793 -5726
execute if score #rg_fast_circuit switch.data matches 1 in switch:game run forceload add 6785 -5854 6793 -5726

execute if score #rg_fast_circuit switch.data matches 1 run scoreboard players set #rg_fast_circuit_y switch.data 85
execute if score #rg_fast_circuit switch.data matches 1 run scoreboard players set #rg_fast_circuit_mod switch.data 0
execute if score #rg_fast_circuit switch.data matches ..350 summon marker run function switch:maps/survival/fast_circuit/regeneration_on_marker

execute if score #rg_fast_circuit switch.data matches 351.. in switch:game run kill @e[type=item,x=6754,y=85,z=-5790,distance=..1000]
execute if score #rg_fast_circuit switch.data matches 351.. run data remove storage switch:maps to_regenerate.fast_circuit

execute if score #rg_fast_circuit switch.data matches 351.. in minecraft:overworld run forceload remove 6716 -5854 6723 -5726
execute if score #rg_fast_circuit switch.data matches 351.. in switch:game run forceload remove 6716 -5854 6723 -5726
execute if score #rg_fast_circuit switch.data matches 351.. in minecraft:overworld run forceload remove 6724 -5854 6730 -5726
execute if score #rg_fast_circuit switch.data matches 351.. in switch:game run forceload remove 6724 -5854 6730 -5726
execute if score #rg_fast_circuit switch.data matches 351.. in minecraft:overworld run forceload remove 6731 -5854 6738 -5726
execute if score #rg_fast_circuit switch.data matches 351.. in switch:game run forceload remove 6731 -5854 6738 -5726
execute if score #rg_fast_circuit switch.data matches 351.. in minecraft:overworld run forceload remove 6739 -5854 6746 -5726
execute if score #rg_fast_circuit switch.data matches 351.. in switch:game run forceload remove 6739 -5854 6746 -5726
execute if score #rg_fast_circuit switch.data matches 351.. in minecraft:overworld run forceload remove 6747 -5854 6753 -5726
execute if score #rg_fast_circuit switch.data matches 351.. in switch:game run forceload remove 6747 -5854 6753 -5726
execute if score #rg_fast_circuit switch.data matches 351.. in minecraft:overworld run forceload remove 6754 -5854 6761 -5726
execute if score #rg_fast_circuit switch.data matches 351.. in switch:game run forceload remove 6754 -5854 6761 -5726
execute if score #rg_fast_circuit switch.data matches 351.. in minecraft:overworld run forceload remove 6762 -5854 6769 -5726
execute if score #rg_fast_circuit switch.data matches 351.. in switch:game run forceload remove 6762 -5854 6769 -5726
execute if score #rg_fast_circuit switch.data matches 351.. in minecraft:overworld run forceload remove 6770 -5854 6777 -5726
execute if score #rg_fast_circuit switch.data matches 351.. in switch:game run forceload remove 6770 -5854 6777 -5726
execute if score #rg_fast_circuit switch.data matches 351.. in minecraft:overworld run forceload remove 6778 -5854 6784 -5726
execute if score #rg_fast_circuit switch.data matches 351.. in switch:game run forceload remove 6778 -5854 6784 -5726
execute if score #rg_fast_circuit switch.data matches 351.. in minecraft:overworld run forceload remove 6785 -5854 6793 -5726
execute if score #rg_fast_circuit switch.data matches 351.. in switch:game run forceload remove 6785 -5854 6793 -5726

execute if score #rg_fast_circuit switch.data matches 351.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Fast Circuit","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"17","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_fast_circuit switch.data matches 351.. run function switch:engine/log_message/apply {message:"Map `Fast Circuit` just regenerated!"}

execute if score #rg_fast_circuit switch.data matches 351.. run scoreboard players reset #rg_fast_circuit switch.data
execute if score #rg_fast_circuit switch.data matches 1.. run schedule function switch:maps/survival/fast_circuit/regenerate 1t

