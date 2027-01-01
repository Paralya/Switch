
#> switch:maps/survival/mario_circuit/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/mario_circuit/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_mario_circuit switch.data 1
execute if score #rg_mario_circuit switch.data matches 1 run data modify storage switch:maps to_regenerate.mario_circuit set value 2b
execute if score #rg_mario_circuit switch.data matches 1 in minecraft:overworld run forceload add 6941 -5860 6949 -5718
execute if score #rg_mario_circuit switch.data matches 1 in switch:game run forceload add 6941 -5860 6949 -5718
execute if score #rg_mario_circuit switch.data matches 1 in minecraft:overworld run forceload add 6950 -5860 6957 -5718
execute if score #rg_mario_circuit switch.data matches 1 in switch:game run forceload add 6950 -5860 6957 -5718
execute if score #rg_mario_circuit switch.data matches 1 in minecraft:overworld run forceload add 6958 -5860 6966 -5718
execute if score #rg_mario_circuit switch.data matches 1 in switch:game run forceload add 6958 -5860 6966 -5718
execute if score #rg_mario_circuit switch.data matches 1 in minecraft:overworld run forceload add 6967 -5860 6975 -5718
execute if score #rg_mario_circuit switch.data matches 1 in switch:game run forceload add 6967 -5860 6975 -5718
execute if score #rg_mario_circuit switch.data matches 1 in minecraft:overworld run forceload add 6976 -5860 6983 -5718
execute if score #rg_mario_circuit switch.data matches 1 in switch:game run forceload add 6976 -5860 6983 -5718
execute if score #rg_mario_circuit switch.data matches 1 in minecraft:overworld run forceload add 6984 -5860 6992 -5718
execute if score #rg_mario_circuit switch.data matches 1 in switch:game run forceload add 6984 -5860 6992 -5718
execute if score #rg_mario_circuit switch.data matches 1 in minecraft:overworld run forceload add 6993 -5860 7001 -5718
execute if score #rg_mario_circuit switch.data matches 1 in switch:game run forceload add 6993 -5860 7001 -5718
execute if score #rg_mario_circuit switch.data matches 1 in minecraft:overworld run forceload add 7002 -5860 7009 -5718
execute if score #rg_mario_circuit switch.data matches 1 in switch:game run forceload add 7002 -5860 7009 -5718
execute if score #rg_mario_circuit switch.data matches 1 in minecraft:overworld run forceload add 7010 -5860 7018 -5718
execute if score #rg_mario_circuit switch.data matches 1 in switch:game run forceload add 7010 -5860 7018 -5718
execute if score #rg_mario_circuit switch.data matches 1 in minecraft:overworld run forceload add 7019 -5860 7026 -5718
execute if score #rg_mario_circuit switch.data matches 1 in switch:game run forceload add 7019 -5860 7026 -5718
execute if score #rg_mario_circuit switch.data matches 1 in minecraft:overworld run forceload add 7027 -5860 7035 -5718
execute if score #rg_mario_circuit switch.data matches 1 in switch:game run forceload add 7027 -5860 7035 -5718
execute if score #rg_mario_circuit switch.data matches 1 in minecraft:overworld run forceload add 7036 -5860 7044 -5718
execute if score #rg_mario_circuit switch.data matches 1 in switch:game run forceload add 7036 -5860 7044 -5718
execute if score #rg_mario_circuit switch.data matches 1 in minecraft:overworld run forceload add 7045 -5860 7052 -5718
execute if score #rg_mario_circuit switch.data matches 1 in switch:game run forceload add 7045 -5860 7052 -5718
execute if score #rg_mario_circuit switch.data matches 1 in minecraft:overworld run forceload add 7053 -5860 7061 -5718
execute if score #rg_mario_circuit switch.data matches 1 in switch:game run forceload add 7053 -5860 7061 -5718
execute if score #rg_mario_circuit switch.data matches 1 in minecraft:overworld run forceload add 7062 -5860 7070 -5718
execute if score #rg_mario_circuit switch.data matches 1 in switch:game run forceload add 7062 -5860 7070 -5718
execute if score #rg_mario_circuit switch.data matches 1 in minecraft:overworld run forceload add 7071 -5860 7078 -5718
execute if score #rg_mario_circuit switch.data matches 1 in switch:game run forceload add 7071 -5860 7078 -5718
execute if score #rg_mario_circuit switch.data matches 1 in minecraft:overworld run forceload add 7079 -5860 7088 -5718
execute if score #rg_mario_circuit switch.data matches 1 in switch:game run forceload add 7079 -5860 7088 -5718

execute if score #rg_mario_circuit switch.data matches 1 run scoreboard players set #rg_mario_circuit_y switch.data 85
execute if score #rg_mario_circuit switch.data matches 1 run scoreboard players set #rg_mario_circuit_mod switch.data 0
execute if score #rg_mario_circuit switch.data matches ..918 summon marker run function switch:maps/survival/mario_circuit/regeneration_on_marker

execute if score #rg_mario_circuit switch.data matches 919.. in switch:game run kill @e[type=item,x=7014,y=85,z=-5789,distance=..1000]
execute if score #rg_mario_circuit switch.data matches 919.. run data remove storage switch:maps to_regenerate.mario_circuit

execute if score #rg_mario_circuit switch.data matches 919.. in minecraft:overworld run forceload remove 6941 -5860 6949 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in switch:game run forceload remove 6941 -5860 6949 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in minecraft:overworld run forceload remove 6950 -5860 6957 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in switch:game run forceload remove 6950 -5860 6957 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in minecraft:overworld run forceload remove 6958 -5860 6966 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in switch:game run forceload remove 6958 -5860 6966 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in minecraft:overworld run forceload remove 6967 -5860 6975 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in switch:game run forceload remove 6967 -5860 6975 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in minecraft:overworld run forceload remove 6976 -5860 6983 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in switch:game run forceload remove 6976 -5860 6983 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in minecraft:overworld run forceload remove 6984 -5860 6992 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in switch:game run forceload remove 6984 -5860 6992 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in minecraft:overworld run forceload remove 6993 -5860 7001 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in switch:game run forceload remove 6993 -5860 7001 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in minecraft:overworld run forceload remove 7002 -5860 7009 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in switch:game run forceload remove 7002 -5860 7009 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in minecraft:overworld run forceload remove 7010 -5860 7018 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in switch:game run forceload remove 7010 -5860 7018 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in minecraft:overworld run forceload remove 7019 -5860 7026 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in switch:game run forceload remove 7019 -5860 7026 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in minecraft:overworld run forceload remove 7027 -5860 7035 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in switch:game run forceload remove 7027 -5860 7035 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in minecraft:overworld run forceload remove 7036 -5860 7044 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in switch:game run forceload remove 7036 -5860 7044 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in minecraft:overworld run forceload remove 7045 -5860 7052 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in switch:game run forceload remove 7045 -5860 7052 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in minecraft:overworld run forceload remove 7053 -5860 7061 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in switch:game run forceload remove 7053 -5860 7061 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in minecraft:overworld run forceload remove 7062 -5860 7070 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in switch:game run forceload remove 7062 -5860 7070 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in minecraft:overworld run forceload remove 7071 -5860 7078 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in switch:game run forceload remove 7071 -5860 7078 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in minecraft:overworld run forceload remove 7079 -5860 7088 -5718
execute if score #rg_mario_circuit switch.data matches 919.. in switch:game run forceload remove 7079 -5860 7088 -5718

execute if score #rg_mario_circuit switch.data matches 919.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Mario Circuit","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"45","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_mario_circuit switch.data matches 919.. run function switch:engine/log_message/apply {message:"Map `Mario Circuit` just regenerated!"}

execute if score #rg_mario_circuit switch.data matches 919.. run scoreboard players reset #rg_mario_circuit switch.data
execute if score #rg_mario_circuit switch.data matches 1.. run schedule function switch:maps/survival/mario_circuit/regenerate 1t

