
#> switch:maps/survival/block_party/regenerate
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:modes/block_party/verify_regeneration
#			switch:maps/survival/block_party/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_block_party switch.data 1
execute if score #rg_block_party switch.data matches 1 run data modify storage switch:maps to_regenerate.block_party set value 2b
execute if score #rg_block_party switch.data matches 1 in minecraft:overworld run forceload add 4078 -10000 4087 -9906
execute if score #rg_block_party switch.data matches 1 in switch:game run forceload add 4078 -10000 4087 -9906
execute if score #rg_block_party switch.data matches 1 in minecraft:overworld run forceload add 4088 -10000 4098 -9906
execute if score #rg_block_party switch.data matches 1 in switch:game run forceload add 4088 -10000 4098 -9906
execute if score #rg_block_party switch.data matches 1 in minecraft:overworld run forceload add 4099 -10000 4108 -9906
execute if score #rg_block_party switch.data matches 1 in switch:game run forceload add 4099 -10000 4108 -9906
execute if score #rg_block_party switch.data matches 1 in minecraft:overworld run forceload add 4109 -10000 4119 -9906
execute if score #rg_block_party switch.data matches 1 in switch:game run forceload add 4109 -10000 4119 -9906
execute if score #rg_block_party switch.data matches 1 in minecraft:overworld run forceload add 4120 -10000 4129 -9906
execute if score #rg_block_party switch.data matches 1 in switch:game run forceload add 4120 -10000 4129 -9906
execute if score #rg_block_party switch.data matches 1 in minecraft:overworld run forceload add 4130 -10000 4140 -9906
execute if score #rg_block_party switch.data matches 1 in switch:game run forceload add 4130 -10000 4140 -9906
execute if score #rg_block_party switch.data matches 1 in minecraft:overworld run forceload add 4141 -10000 4150 -9906
execute if score #rg_block_party switch.data matches 1 in switch:game run forceload add 4141 -10000 4150 -9906
execute if score #rg_block_party switch.data matches 1 in minecraft:overworld run forceload add 4151 -10000 4161 -9906
execute if score #rg_block_party switch.data matches 1 in switch:game run forceload add 4151 -10000 4161 -9906
execute if score #rg_block_party switch.data matches 1 in minecraft:overworld run forceload add 4162 -10000 4172 -9906
execute if score #rg_block_party switch.data matches 1 in switch:game run forceload add 4162 -10000 4172 -9906

execute if score #rg_block_party switch.data matches 1 run scoreboard players set #rg_block_party_y switch.data -63
execute if score #rg_block_party switch.data matches 1 run scoreboard players set #rg_block_party_mod switch.data 0
execute if score #rg_block_party switch.data matches ..1629 summon marker run function switch:maps/survival/block_party/regeneration_on_marker

execute if score #rg_block_party switch.data matches 1630.. in switch:game run kill @e[type=item,x=4125,y=-63,z=-9953,distance=..1000]
execute if score #rg_block_party switch.data matches 1630.. run data remove storage switch:maps to_regenerate.block_party

execute if score #rg_block_party switch.data matches 1630.. in minecraft:overworld run forceload remove 4078 -10000 4087 -9906
execute if score #rg_block_party switch.data matches 1630.. in switch:game run forceload remove 4078 -10000 4087 -9906
execute if score #rg_block_party switch.data matches 1630.. in minecraft:overworld run forceload remove 4088 -10000 4098 -9906
execute if score #rg_block_party switch.data matches 1630.. in switch:game run forceload remove 4088 -10000 4098 -9906
execute if score #rg_block_party switch.data matches 1630.. in minecraft:overworld run forceload remove 4099 -10000 4108 -9906
execute if score #rg_block_party switch.data matches 1630.. in switch:game run forceload remove 4099 -10000 4108 -9906
execute if score #rg_block_party switch.data matches 1630.. in minecraft:overworld run forceload remove 4109 -10000 4119 -9906
execute if score #rg_block_party switch.data matches 1630.. in switch:game run forceload remove 4109 -10000 4119 -9906
execute if score #rg_block_party switch.data matches 1630.. in minecraft:overworld run forceload remove 4120 -10000 4129 -9906
execute if score #rg_block_party switch.data matches 1630.. in switch:game run forceload remove 4120 -10000 4129 -9906
execute if score #rg_block_party switch.data matches 1630.. in minecraft:overworld run forceload remove 4130 -10000 4140 -9906
execute if score #rg_block_party switch.data matches 1630.. in switch:game run forceload remove 4130 -10000 4140 -9906
execute if score #rg_block_party switch.data matches 1630.. in minecraft:overworld run forceload remove 4141 -10000 4150 -9906
execute if score #rg_block_party switch.data matches 1630.. in switch:game run forceload remove 4141 -10000 4150 -9906
execute if score #rg_block_party switch.data matches 1630.. in minecraft:overworld run forceload remove 4151 -10000 4161 -9906
execute if score #rg_block_party switch.data matches 1630.. in switch:game run forceload remove 4151 -10000 4161 -9906
execute if score #rg_block_party switch.data matches 1630.. in minecraft:overworld run forceload remove 4162 -10000 4172 -9906
execute if score #rg_block_party switch.data matches 1630.. in switch:game run forceload remove 4162 -10000 4172 -9906

execute if score #rg_block_party switch.data matches 1630.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Block Party","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"1","color":"#FFA600"},{"text":"m","color":"#FFE60A"},{"text":"21","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_block_party switch.data matches 1630.. run function switch:engine/log_message/apply {message:"Map `Block Party` just regenerated!"}

execute if score #rg_block_party switch.data matches 1630.. run scoreboard players reset #rg_block_party switch.data
execute if score #rg_block_party switch.data matches 1.. run schedule function switch:maps/survival/block_party/regenerate 1t

