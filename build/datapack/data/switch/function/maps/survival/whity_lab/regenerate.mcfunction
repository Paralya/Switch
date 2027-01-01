
#> switch:maps/survival/whity_lab/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/whity_lab/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_whity_lab switch.data 1
execute if score #rg_whity_lab switch.data matches 1 run data modify storage switch:maps to_regenerate.whity_lab set value 2b
execute if score #rg_whity_lab switch.data matches 1 in minecraft:overworld run forceload add -8000 2000 -7991 2102
execute if score #rg_whity_lab switch.data matches 1 in switch:game run forceload add -8000 2000 -7991 2102
execute if score #rg_whity_lab switch.data matches 1 in minecraft:overworld run forceload add -7990 2000 -7981 2102
execute if score #rg_whity_lab switch.data matches 1 in switch:game run forceload add -7990 2000 -7981 2102
execute if score #rg_whity_lab switch.data matches 1 in minecraft:overworld run forceload add -7980 2000 -7970 2102
execute if score #rg_whity_lab switch.data matches 1 in switch:game run forceload add -7980 2000 -7970 2102
execute if score #rg_whity_lab switch.data matches 1 in minecraft:overworld run forceload add -7969 2000 -7960 2102
execute if score #rg_whity_lab switch.data matches 1 in switch:game run forceload add -7969 2000 -7960 2102
execute if score #rg_whity_lab switch.data matches 1 in minecraft:overworld run forceload add -7959 2000 -7950 2102
execute if score #rg_whity_lab switch.data matches 1 in switch:game run forceload add -7959 2000 -7950 2102
execute if score #rg_whity_lab switch.data matches 1 in minecraft:overworld run forceload add -7949 2000 -7940 2102
execute if score #rg_whity_lab switch.data matches 1 in switch:game run forceload add -7949 2000 -7940 2102
execute if score #rg_whity_lab switch.data matches 1 in minecraft:overworld run forceload add -7939 2000 -7930 2102
execute if score #rg_whity_lab switch.data matches 1 in switch:game run forceload add -7939 2000 -7930 2102
execute if score #rg_whity_lab switch.data matches 1 in minecraft:overworld run forceload add -7929 2000 -7919 2102
execute if score #rg_whity_lab switch.data matches 1 in switch:game run forceload add -7929 2000 -7919 2102
execute if score #rg_whity_lab switch.data matches 1 in minecraft:overworld run forceload add -7918 2000 -7909 2102
execute if score #rg_whity_lab switch.data matches 1 in switch:game run forceload add -7918 2000 -7909 2102
execute if score #rg_whity_lab switch.data matches 1 in minecraft:overworld run forceload add -7908 2000 -7898 2102
execute if score #rg_whity_lab switch.data matches 1 in switch:game run forceload add -7908 2000 -7898 2102

execute if score #rg_whity_lab switch.data matches 1 run scoreboard players set #rg_whity_lab_y switch.data 100
execute if score #rg_whity_lab switch.data matches 1 run scoreboard players set #rg_whity_lab_mod switch.data 0
execute if score #rg_whity_lab switch.data matches ..880 summon marker run function switch:maps/survival/whity_lab/regeneration_on_marker

execute if score #rg_whity_lab switch.data matches 881.. in switch:game run kill @e[type=item,x=-7949,y=100,z=2051,distance=..1000]
execute if score #rg_whity_lab switch.data matches 881.. run data remove storage switch:maps to_regenerate.whity_lab

execute if score #rg_whity_lab switch.data matches 881.. in minecraft:overworld run forceload remove -8000 2000 -7991 2102
execute if score #rg_whity_lab switch.data matches 881.. in switch:game run forceload remove -8000 2000 -7991 2102
execute if score #rg_whity_lab switch.data matches 881.. in minecraft:overworld run forceload remove -7990 2000 -7981 2102
execute if score #rg_whity_lab switch.data matches 881.. in switch:game run forceload remove -7990 2000 -7981 2102
execute if score #rg_whity_lab switch.data matches 881.. in minecraft:overworld run forceload remove -7980 2000 -7970 2102
execute if score #rg_whity_lab switch.data matches 881.. in switch:game run forceload remove -7980 2000 -7970 2102
execute if score #rg_whity_lab switch.data matches 881.. in minecraft:overworld run forceload remove -7969 2000 -7960 2102
execute if score #rg_whity_lab switch.data matches 881.. in switch:game run forceload remove -7969 2000 -7960 2102
execute if score #rg_whity_lab switch.data matches 881.. in minecraft:overworld run forceload remove -7959 2000 -7950 2102
execute if score #rg_whity_lab switch.data matches 881.. in switch:game run forceload remove -7959 2000 -7950 2102
execute if score #rg_whity_lab switch.data matches 881.. in minecraft:overworld run forceload remove -7949 2000 -7940 2102
execute if score #rg_whity_lab switch.data matches 881.. in switch:game run forceload remove -7949 2000 -7940 2102
execute if score #rg_whity_lab switch.data matches 881.. in minecraft:overworld run forceload remove -7939 2000 -7930 2102
execute if score #rg_whity_lab switch.data matches 881.. in switch:game run forceload remove -7939 2000 -7930 2102
execute if score #rg_whity_lab switch.data matches 881.. in minecraft:overworld run forceload remove -7929 2000 -7919 2102
execute if score #rg_whity_lab switch.data matches 881.. in switch:game run forceload remove -7929 2000 -7919 2102
execute if score #rg_whity_lab switch.data matches 881.. in minecraft:overworld run forceload remove -7918 2000 -7909 2102
execute if score #rg_whity_lab switch.data matches 881.. in switch:game run forceload remove -7918 2000 -7909 2102
execute if score #rg_whity_lab switch.data matches 881.. in minecraft:overworld run forceload remove -7908 2000 -7898 2102
execute if score #rg_whity_lab switch.data matches 881.. in switch:game run forceload remove -7908 2000 -7898 2102

execute if score #rg_whity_lab switch.data matches 881.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Whity Lab","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"44","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_whity_lab switch.data matches 881.. run function switch:engine/log_message/apply {message:"Map `Whity Lab` just regenerated!"}

execute if score #rg_whity_lab switch.data matches 881.. run scoreboard players reset #rg_whity_lab switch.data
execute if score #rg_whity_lab switch.data matches 1.. run schedule function switch:maps/survival/whity_lab/regenerate 1t

