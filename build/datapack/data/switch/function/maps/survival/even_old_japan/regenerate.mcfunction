
#> switch:maps/survival/even_old_japan/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/even_old_japan/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_even_old_japan switch.data 1
execute if score #rg_even_old_japan switch.data matches 1 run data modify storage switch:maps to_regenerate.even_old_japan set value 2b
execute if score #rg_even_old_japan switch.data matches 1 in minecraft:overworld run forceload add 12000 -12000 12009 -11900
execute if score #rg_even_old_japan switch.data matches 1 in switch:game run forceload add 12000 -12000 12009 -11900
execute if score #rg_even_old_japan switch.data matches 1 in minecraft:overworld run forceload add 12010 -12000 12019 -11900
execute if score #rg_even_old_japan switch.data matches 1 in switch:game run forceload add 12010 -12000 12019 -11900
execute if score #rg_even_old_japan switch.data matches 1 in minecraft:overworld run forceload add 12020 -12000 12029 -11900
execute if score #rg_even_old_japan switch.data matches 1 in switch:game run forceload add 12020 -12000 12029 -11900
execute if score #rg_even_old_japan switch.data matches 1 in minecraft:overworld run forceload add 12030 -12000 12039 -11900
execute if score #rg_even_old_japan switch.data matches 1 in switch:game run forceload add 12030 -12000 12039 -11900
execute if score #rg_even_old_japan switch.data matches 1 in minecraft:overworld run forceload add 12040 -12000 12049 -11900
execute if score #rg_even_old_japan switch.data matches 1 in switch:game run forceload add 12040 -12000 12049 -11900
execute if score #rg_even_old_japan switch.data matches 1 in minecraft:overworld run forceload add 12050 -12000 12059 -11900
execute if score #rg_even_old_japan switch.data matches 1 in switch:game run forceload add 12050 -12000 12059 -11900
execute if score #rg_even_old_japan switch.data matches 1 in minecraft:overworld run forceload add 12060 -12000 12069 -11900
execute if score #rg_even_old_japan switch.data matches 1 in switch:game run forceload add 12060 -12000 12069 -11900
execute if score #rg_even_old_japan switch.data matches 1 in minecraft:overworld run forceload add 12070 -12000 12079 -11900
execute if score #rg_even_old_japan switch.data matches 1 in switch:game run forceload add 12070 -12000 12079 -11900
execute if score #rg_even_old_japan switch.data matches 1 in minecraft:overworld run forceload add 12080 -12000 12089 -11900
execute if score #rg_even_old_japan switch.data matches 1 in switch:game run forceload add 12080 -12000 12089 -11900
execute if score #rg_even_old_japan switch.data matches 1 in minecraft:overworld run forceload add 12090 -12000 12100 -11900
execute if score #rg_even_old_japan switch.data matches 1 in switch:game run forceload add 12090 -12000 12100 -11900

execute if score #rg_even_old_japan switch.data matches 1 run scoreboard players set #rg_even_old_japan_y switch.data 100
execute if score #rg_even_old_japan switch.data matches 1 run scoreboard players set #rg_even_old_japan_mod switch.data 0
execute if score #rg_even_old_japan switch.data matches ..530 summon marker run function switch:maps/survival/even_old_japan/regeneration_on_marker

execute if score #rg_even_old_japan switch.data matches 531.. in switch:game run kill @e[type=item,x=12050,y=100,z=-11950,distance=..1000]
execute if score #rg_even_old_japan switch.data matches 531.. run data remove storage switch:maps to_regenerate.even_old_japan

execute if score #rg_even_old_japan switch.data matches 531.. in minecraft:overworld run forceload remove 12000 -12000 12009 -11900
execute if score #rg_even_old_japan switch.data matches 531.. in switch:game run forceload remove 12000 -12000 12009 -11900
execute if score #rg_even_old_japan switch.data matches 531.. in minecraft:overworld run forceload remove 12010 -12000 12019 -11900
execute if score #rg_even_old_japan switch.data matches 531.. in switch:game run forceload remove 12010 -12000 12019 -11900
execute if score #rg_even_old_japan switch.data matches 531.. in minecraft:overworld run forceload remove 12020 -12000 12029 -11900
execute if score #rg_even_old_japan switch.data matches 531.. in switch:game run forceload remove 12020 -12000 12029 -11900
execute if score #rg_even_old_japan switch.data matches 531.. in minecraft:overworld run forceload remove 12030 -12000 12039 -11900
execute if score #rg_even_old_japan switch.data matches 531.. in switch:game run forceload remove 12030 -12000 12039 -11900
execute if score #rg_even_old_japan switch.data matches 531.. in minecraft:overworld run forceload remove 12040 -12000 12049 -11900
execute if score #rg_even_old_japan switch.data matches 531.. in switch:game run forceload remove 12040 -12000 12049 -11900
execute if score #rg_even_old_japan switch.data matches 531.. in minecraft:overworld run forceload remove 12050 -12000 12059 -11900
execute if score #rg_even_old_japan switch.data matches 531.. in switch:game run forceload remove 12050 -12000 12059 -11900
execute if score #rg_even_old_japan switch.data matches 531.. in minecraft:overworld run forceload remove 12060 -12000 12069 -11900
execute if score #rg_even_old_japan switch.data matches 531.. in switch:game run forceload remove 12060 -12000 12069 -11900
execute if score #rg_even_old_japan switch.data matches 531.. in minecraft:overworld run forceload remove 12070 -12000 12079 -11900
execute if score #rg_even_old_japan switch.data matches 531.. in switch:game run forceload remove 12070 -12000 12079 -11900
execute if score #rg_even_old_japan switch.data matches 531.. in minecraft:overworld run forceload remove 12080 -12000 12089 -11900
execute if score #rg_even_old_japan switch.data matches 531.. in switch:game run forceload remove 12080 -12000 12089 -11900
execute if score #rg_even_old_japan switch.data matches 531.. in minecraft:overworld run forceload remove 12090 -12000 12100 -11900
execute if score #rg_even_old_japan switch.data matches 531.. in switch:game run forceload remove 12090 -12000 12100 -11900

execute if score #rg_even_old_japan switch.data matches 531.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Old Japan","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"26","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_even_old_japan switch.data matches 531.. run function switch:engine/log_message/apply {message:"Map `Old Japan` just regenerated!"}

execute if score #rg_even_old_japan switch.data matches 531.. run scoreboard players reset #rg_even_old_japan switch.data
execute if score #rg_even_old_japan switch.data matches 1.. run schedule function switch:maps/survival/even_old_japan/regenerate 1t

