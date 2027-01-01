
#> switch:maps/survival/pillars_of_fortune/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/pillars_of_fortune/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_pillars_of_fortune switch.data 1
execute if score #rg_pillars_of_fortune switch.data matches 1 run data modify storage switch:maps to_regenerate.pillars_of_fortune set value 2b
execute if score #rg_pillars_of_fortune switch.data matches 1 in minecraft:overworld run forceload add 10000 -12000 10009 -11900
execute if score #rg_pillars_of_fortune switch.data matches 1 in switch:game run forceload add 10000 -12000 10009 -11900
execute if score #rg_pillars_of_fortune switch.data matches 1 in minecraft:overworld run forceload add 10010 -12000 10019 -11900
execute if score #rg_pillars_of_fortune switch.data matches 1 in switch:game run forceload add 10010 -12000 10019 -11900
execute if score #rg_pillars_of_fortune switch.data matches 1 in minecraft:overworld run forceload add 10020 -12000 10029 -11900
execute if score #rg_pillars_of_fortune switch.data matches 1 in switch:game run forceload add 10020 -12000 10029 -11900
execute if score #rg_pillars_of_fortune switch.data matches 1 in minecraft:overworld run forceload add 10030 -12000 10039 -11900
execute if score #rg_pillars_of_fortune switch.data matches 1 in switch:game run forceload add 10030 -12000 10039 -11900
execute if score #rg_pillars_of_fortune switch.data matches 1 in minecraft:overworld run forceload add 10040 -12000 10049 -11900
execute if score #rg_pillars_of_fortune switch.data matches 1 in switch:game run forceload add 10040 -12000 10049 -11900
execute if score #rg_pillars_of_fortune switch.data matches 1 in minecraft:overworld run forceload add 10050 -12000 10059 -11900
execute if score #rg_pillars_of_fortune switch.data matches 1 in switch:game run forceload add 10050 -12000 10059 -11900
execute if score #rg_pillars_of_fortune switch.data matches 1 in minecraft:overworld run forceload add 10060 -12000 10069 -11900
execute if score #rg_pillars_of_fortune switch.data matches 1 in switch:game run forceload add 10060 -12000 10069 -11900
execute if score #rg_pillars_of_fortune switch.data matches 1 in minecraft:overworld run forceload add 10070 -12000 10079 -11900
execute if score #rg_pillars_of_fortune switch.data matches 1 in switch:game run forceload add 10070 -12000 10079 -11900
execute if score #rg_pillars_of_fortune switch.data matches 1 in minecraft:overworld run forceload add 10080 -12000 10089 -11900
execute if score #rg_pillars_of_fortune switch.data matches 1 in switch:game run forceload add 10080 -12000 10089 -11900
execute if score #rg_pillars_of_fortune switch.data matches 1 in minecraft:overworld run forceload add 10090 -12000 10100 -11900
execute if score #rg_pillars_of_fortune switch.data matches 1 in switch:game run forceload add 10090 -12000 10100 -11900

execute if score #rg_pillars_of_fortune switch.data matches 1 run scoreboard players set #rg_pillars_of_fortune_y switch.data 100
execute if score #rg_pillars_of_fortune switch.data matches 1 run scoreboard players set #rg_pillars_of_fortune_mod switch.data 0
execute if score #rg_pillars_of_fortune switch.data matches ..910 summon marker run function switch:maps/survival/pillars_of_fortune/regeneration_on_marker

execute if score #rg_pillars_of_fortune switch.data matches 911.. in switch:game run kill @e[type=item,x=10050,y=100,z=-11950,distance=..1000]
execute if score #rg_pillars_of_fortune switch.data matches 911.. run data remove storage switch:maps to_regenerate.pillars_of_fortune

execute if score #rg_pillars_of_fortune switch.data matches 911.. in minecraft:overworld run forceload remove 10000 -12000 10009 -11900
execute if score #rg_pillars_of_fortune switch.data matches 911.. in switch:game run forceload remove 10000 -12000 10009 -11900
execute if score #rg_pillars_of_fortune switch.data matches 911.. in minecraft:overworld run forceload remove 10010 -12000 10019 -11900
execute if score #rg_pillars_of_fortune switch.data matches 911.. in switch:game run forceload remove 10010 -12000 10019 -11900
execute if score #rg_pillars_of_fortune switch.data matches 911.. in minecraft:overworld run forceload remove 10020 -12000 10029 -11900
execute if score #rg_pillars_of_fortune switch.data matches 911.. in switch:game run forceload remove 10020 -12000 10029 -11900
execute if score #rg_pillars_of_fortune switch.data matches 911.. in minecraft:overworld run forceload remove 10030 -12000 10039 -11900
execute if score #rg_pillars_of_fortune switch.data matches 911.. in switch:game run forceload remove 10030 -12000 10039 -11900
execute if score #rg_pillars_of_fortune switch.data matches 911.. in minecraft:overworld run forceload remove 10040 -12000 10049 -11900
execute if score #rg_pillars_of_fortune switch.data matches 911.. in switch:game run forceload remove 10040 -12000 10049 -11900
execute if score #rg_pillars_of_fortune switch.data matches 911.. in minecraft:overworld run forceload remove 10050 -12000 10059 -11900
execute if score #rg_pillars_of_fortune switch.data matches 911.. in switch:game run forceload remove 10050 -12000 10059 -11900
execute if score #rg_pillars_of_fortune switch.data matches 911.. in minecraft:overworld run forceload remove 10060 -12000 10069 -11900
execute if score #rg_pillars_of_fortune switch.data matches 911.. in switch:game run forceload remove 10060 -12000 10069 -11900
execute if score #rg_pillars_of_fortune switch.data matches 911.. in minecraft:overworld run forceload remove 10070 -12000 10079 -11900
execute if score #rg_pillars_of_fortune switch.data matches 911.. in switch:game run forceload remove 10070 -12000 10079 -11900
execute if score #rg_pillars_of_fortune switch.data matches 911.. in minecraft:overworld run forceload remove 10080 -12000 10089 -11900
execute if score #rg_pillars_of_fortune switch.data matches 911.. in switch:game run forceload remove 10080 -12000 10089 -11900
execute if score #rg_pillars_of_fortune switch.data matches 911.. in minecraft:overworld run forceload remove 10090 -12000 10100 -11900
execute if score #rg_pillars_of_fortune switch.data matches 911.. in switch:game run forceload remove 10090 -12000 10100 -11900
execute if score #rg_pillars_of_fortune switch.data matches 911.. run function switch:welcome/settle/pillars_of_fortune

execute if score #rg_pillars_of_fortune switch.data matches 911.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Icy Ground Circle","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"45","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_pillars_of_fortune switch.data matches 911.. run function switch:engine/log_message/apply {message:"Map `Icy Ground Circle` just regenerated!"}

execute if score #rg_pillars_of_fortune switch.data matches 911.. run scoreboard players reset #rg_pillars_of_fortune switch.data
execute if score #rg_pillars_of_fortune switch.data matches 1.. run schedule function switch:maps/survival/pillars_of_fortune/regenerate 1t

