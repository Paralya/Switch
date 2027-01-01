
#> switch:maps/survival/cigogne/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/cigogne/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_cigogne switch.data 1
execute if score #rg_cigogne switch.data matches 1 run data modify storage switch:maps to_regenerate.cigogne set value 2b
execute if score #rg_cigogne switch.data matches 1 in minecraft:overworld run forceload add 8000 10000 8009 10108
execute if score #rg_cigogne switch.data matches 1 in switch:game run forceload add 8000 10000 8009 10108
execute if score #rg_cigogne switch.data matches 1 in minecraft:overworld run forceload add 8010 10000 8019 10108
execute if score #rg_cigogne switch.data matches 1 in switch:game run forceload add 8010 10000 8019 10108
execute if score #rg_cigogne switch.data matches 1 in minecraft:overworld run forceload add 8020 10000 8028 10108
execute if score #rg_cigogne switch.data matches 1 in switch:game run forceload add 8020 10000 8028 10108
execute if score #rg_cigogne switch.data matches 1 in minecraft:overworld run forceload add 8029 10000 8038 10108
execute if score #rg_cigogne switch.data matches 1 in switch:game run forceload add 8029 10000 8038 10108
execute if score #rg_cigogne switch.data matches 1 in minecraft:overworld run forceload add 8039 10000 8048 10108
execute if score #rg_cigogne switch.data matches 1 in switch:game run forceload add 8039 10000 8048 10108
execute if score #rg_cigogne switch.data matches 1 in minecraft:overworld run forceload add 8049 10000 8058 10108
execute if score #rg_cigogne switch.data matches 1 in switch:game run forceload add 8049 10000 8058 10108
execute if score #rg_cigogne switch.data matches 1 in minecraft:overworld run forceload add 8059 10000 8068 10108
execute if score #rg_cigogne switch.data matches 1 in switch:game run forceload add 8059 10000 8068 10108
execute if score #rg_cigogne switch.data matches 1 in minecraft:overworld run forceload add 8069 10000 8078 10108
execute if score #rg_cigogne switch.data matches 1 in switch:game run forceload add 8069 10000 8078 10108
execute if score #rg_cigogne switch.data matches 1 in minecraft:overworld run forceload add 8079 10000 8087 10108
execute if score #rg_cigogne switch.data matches 1 in switch:game run forceload add 8079 10000 8087 10108
execute if score #rg_cigogne switch.data matches 1 in minecraft:overworld run forceload add 8088 10000 8097 10108
execute if score #rg_cigogne switch.data matches 1 in switch:game run forceload add 8088 10000 8097 10108
execute if score #rg_cigogne switch.data matches 1 in minecraft:overworld run forceload add 8098 10000 8108 10108
execute if score #rg_cigogne switch.data matches 1 in switch:game run forceload add 8098 10000 8108 10108

execute if score #rg_cigogne switch.data matches 1 run scoreboard players set #rg_cigogne_y switch.data 100
execute if score #rg_cigogne switch.data matches 1 run scoreboard players set #rg_cigogne_mod switch.data 0
execute if score #rg_cigogne switch.data matches ..528 summon marker run function switch:maps/survival/cigogne/regeneration_on_marker

execute if score #rg_cigogne switch.data matches 529.. in switch:game run kill @e[type=item,x=8054,y=100,z=10054,distance=..1000]
execute if score #rg_cigogne switch.data matches 529.. run data remove storage switch:maps to_regenerate.cigogne

execute if score #rg_cigogne switch.data matches 529.. in minecraft:overworld run forceload remove 8000 10000 8009 10108
execute if score #rg_cigogne switch.data matches 529.. in switch:game run forceload remove 8000 10000 8009 10108
execute if score #rg_cigogne switch.data matches 529.. in minecraft:overworld run forceload remove 8010 10000 8019 10108
execute if score #rg_cigogne switch.data matches 529.. in switch:game run forceload remove 8010 10000 8019 10108
execute if score #rg_cigogne switch.data matches 529.. in minecraft:overworld run forceload remove 8020 10000 8028 10108
execute if score #rg_cigogne switch.data matches 529.. in switch:game run forceload remove 8020 10000 8028 10108
execute if score #rg_cigogne switch.data matches 529.. in minecraft:overworld run forceload remove 8029 10000 8038 10108
execute if score #rg_cigogne switch.data matches 529.. in switch:game run forceload remove 8029 10000 8038 10108
execute if score #rg_cigogne switch.data matches 529.. in minecraft:overworld run forceload remove 8039 10000 8048 10108
execute if score #rg_cigogne switch.data matches 529.. in switch:game run forceload remove 8039 10000 8048 10108
execute if score #rg_cigogne switch.data matches 529.. in minecraft:overworld run forceload remove 8049 10000 8058 10108
execute if score #rg_cigogne switch.data matches 529.. in switch:game run forceload remove 8049 10000 8058 10108
execute if score #rg_cigogne switch.data matches 529.. in minecraft:overworld run forceload remove 8059 10000 8068 10108
execute if score #rg_cigogne switch.data matches 529.. in switch:game run forceload remove 8059 10000 8068 10108
execute if score #rg_cigogne switch.data matches 529.. in minecraft:overworld run forceload remove 8069 10000 8078 10108
execute if score #rg_cigogne switch.data matches 529.. in switch:game run forceload remove 8069 10000 8078 10108
execute if score #rg_cigogne switch.data matches 529.. in minecraft:overworld run forceload remove 8079 10000 8087 10108
execute if score #rg_cigogne switch.data matches 529.. in switch:game run forceload remove 8079 10000 8087 10108
execute if score #rg_cigogne switch.data matches 529.. in minecraft:overworld run forceload remove 8088 10000 8097 10108
execute if score #rg_cigogne switch.data matches 529.. in switch:game run forceload remove 8088 10000 8097 10108
execute if score #rg_cigogne switch.data matches 529.. in minecraft:overworld run forceload remove 8098 10000 8108 10108
execute if score #rg_cigogne switch.data matches 529.. in switch:game run forceload remove 8098 10000 8108 10108

execute if score #rg_cigogne switch.data matches 529.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Cigogne","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"26","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_cigogne switch.data matches 529.. run function switch:engine/log_message/apply {message:"Map `Cigogne` just regenerated!"}

execute if score #rg_cigogne switch.data matches 529.. run scoreboard players reset #rg_cigogne switch.data
execute if score #rg_cigogne switch.data matches 1.. run schedule function switch:maps/survival/cigogne/regenerate 1t

