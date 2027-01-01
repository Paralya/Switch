
#> switch:maps/survival/tnt_run_futuristic/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/tnt_run_futuristic/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_tnt_run_futuristic switch.data 1
execute if score #rg_tnt_run_futuristic switch.data matches 1 run data modify storage switch:maps to_regenerate.tnt_run_futuristic set value 2b
execute if score #rg_tnt_run_futuristic switch.data matches 1 in minecraft:overworld run forceload add 2000 -10000 2011 -9954
execute if score #rg_tnt_run_futuristic switch.data matches 1 in switch:game run forceload add 2000 -10000 2011 -9954
execute if score #rg_tnt_run_futuristic switch.data matches 1 in minecraft:overworld run forceload add 2012 -10000 2023 -9954
execute if score #rg_tnt_run_futuristic switch.data matches 1 in switch:game run forceload add 2012 -10000 2023 -9954
execute if score #rg_tnt_run_futuristic switch.data matches 1 in minecraft:overworld run forceload add 2024 -10000 2034 -9954
execute if score #rg_tnt_run_futuristic switch.data matches 1 in switch:game run forceload add 2024 -10000 2034 -9954
execute if score #rg_tnt_run_futuristic switch.data matches 1 in minecraft:overworld run forceload add 2035 -10000 2046 -9954
execute if score #rg_tnt_run_futuristic switch.data matches 1 in switch:game run forceload add 2035 -10000 2046 -9954
execute if score #rg_tnt_run_futuristic switch.data matches 1 in minecraft:overworld run forceload add 2047 -10000 2059 -9954
execute if score #rg_tnt_run_futuristic switch.data matches 1 in switch:game run forceload add 2047 -10000 2059 -9954

execute if score #rg_tnt_run_futuristic switch.data matches 1 run scoreboard players set #rg_tnt_run_futuristic_y switch.data 100
execute if score #rg_tnt_run_futuristic switch.data matches 1 run scoreboard players set #rg_tnt_run_futuristic_mod switch.data 0
execute if score #rg_tnt_run_futuristic switch.data matches ..345 summon marker run function switch:maps/survival/tnt_run_futuristic/regeneration_on_marker

execute if score #rg_tnt_run_futuristic switch.data matches 346.. in switch:game run kill @e[type=item,x=2029,y=100,z=-9977,distance=..1000]
execute if score #rg_tnt_run_futuristic switch.data matches 346.. run data remove storage switch:maps to_regenerate.tnt_run_futuristic

execute if score #rg_tnt_run_futuristic switch.data matches 346.. in minecraft:overworld run forceload remove 2000 -10000 2011 -9954
execute if score #rg_tnt_run_futuristic switch.data matches 346.. in switch:game run forceload remove 2000 -10000 2011 -9954
execute if score #rg_tnt_run_futuristic switch.data matches 346.. in minecraft:overworld run forceload remove 2012 -10000 2023 -9954
execute if score #rg_tnt_run_futuristic switch.data matches 346.. in switch:game run forceload remove 2012 -10000 2023 -9954
execute if score #rg_tnt_run_futuristic switch.data matches 346.. in minecraft:overworld run forceload remove 2024 -10000 2034 -9954
execute if score #rg_tnt_run_futuristic switch.data matches 346.. in switch:game run forceload remove 2024 -10000 2034 -9954
execute if score #rg_tnt_run_futuristic switch.data matches 346.. in minecraft:overworld run forceload remove 2035 -10000 2046 -9954
execute if score #rg_tnt_run_futuristic switch.data matches 346.. in switch:game run forceload remove 2035 -10000 2046 -9954
execute if score #rg_tnt_run_futuristic switch.data matches 346.. in minecraft:overworld run forceload remove 2047 -10000 2059 -9954
execute if score #rg_tnt_run_futuristic switch.data matches 346.. in switch:game run forceload remove 2047 -10000 2059 -9954

execute if score #rg_tnt_run_futuristic switch.data matches 346.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"TNT Run Futuristic","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"17","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_tnt_run_futuristic switch.data matches 346.. run function switch:engine/log_message/apply {message:"Map `TNT Run Futuristic` just regenerated!"}

execute if score #rg_tnt_run_futuristic switch.data matches 346.. run scoreboard players reset #rg_tnt_run_futuristic switch.data
execute if score #rg_tnt_run_futuristic switch.data matches 1.. run schedule function switch:maps/survival/tnt_run_futuristic/regenerate 1t

