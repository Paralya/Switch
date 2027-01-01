
#> switch:maps/survival/zonweeb_main/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/zonweeb_main/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_zonweeb_main switch.data 1
execute if score #rg_zonweeb_main switch.data matches 1 run data modify storage switch:maps to_regenerate.zonweeb_main set value 2b
execute if score #rg_zonweeb_main switch.data matches 1 in minecraft:overworld run forceload add 6000 0 6009 100
execute if score #rg_zonweeb_main switch.data matches 1 in switch:game run forceload add 6000 0 6009 100
execute if score #rg_zonweeb_main switch.data matches 1 in minecraft:overworld run forceload add 6010 0 6019 100
execute if score #rg_zonweeb_main switch.data matches 1 in switch:game run forceload add 6010 0 6019 100
execute if score #rg_zonweeb_main switch.data matches 1 in minecraft:overworld run forceload add 6020 0 6029 100
execute if score #rg_zonweeb_main switch.data matches 1 in switch:game run forceload add 6020 0 6029 100
execute if score #rg_zonweeb_main switch.data matches 1 in minecraft:overworld run forceload add 6030 0 6039 100
execute if score #rg_zonweeb_main switch.data matches 1 in switch:game run forceload add 6030 0 6039 100
execute if score #rg_zonweeb_main switch.data matches 1 in minecraft:overworld run forceload add 6040 0 6049 100
execute if score #rg_zonweeb_main switch.data matches 1 in switch:game run forceload add 6040 0 6049 100
execute if score #rg_zonweeb_main switch.data matches 1 in minecraft:overworld run forceload add 6050 0 6059 100
execute if score #rg_zonweeb_main switch.data matches 1 in switch:game run forceload add 6050 0 6059 100
execute if score #rg_zonweeb_main switch.data matches 1 in minecraft:overworld run forceload add 6060 0 6069 100
execute if score #rg_zonweeb_main switch.data matches 1 in switch:game run forceload add 6060 0 6069 100
execute if score #rg_zonweeb_main switch.data matches 1 in minecraft:overworld run forceload add 6070 0 6079 100
execute if score #rg_zonweeb_main switch.data matches 1 in switch:game run forceload add 6070 0 6079 100
execute if score #rg_zonweeb_main switch.data matches 1 in minecraft:overworld run forceload add 6080 0 6089 100
execute if score #rg_zonweeb_main switch.data matches 1 in switch:game run forceload add 6080 0 6089 100
execute if score #rg_zonweeb_main switch.data matches 1 in minecraft:overworld run forceload add 6090 0 6100 100
execute if score #rg_zonweeb_main switch.data matches 1 in switch:game run forceload add 6090 0 6100 100

execute if score #rg_zonweeb_main switch.data matches 1 run scoreboard players set #rg_zonweeb_main_y switch.data 100
execute if score #rg_zonweeb_main switch.data matches 1 run scoreboard players set #rg_zonweeb_main_mod switch.data 0
execute if score #rg_zonweeb_main switch.data matches ..450 summon marker run function switch:maps/survival/zonweeb_main/regeneration_on_marker

execute if score #rg_zonweeb_main switch.data matches 451.. in switch:game run kill @e[type=item,x=6050,y=100,z=50,distance=..1000]
execute if score #rg_zonweeb_main switch.data matches 451.. run data remove storage switch:maps to_regenerate.zonweeb_main

execute if score #rg_zonweeb_main switch.data matches 451.. in minecraft:overworld run forceload remove 6000 0 6009 100
execute if score #rg_zonweeb_main switch.data matches 451.. in switch:game run forceload remove 6000 0 6009 100
execute if score #rg_zonweeb_main switch.data matches 451.. in minecraft:overworld run forceload remove 6010 0 6019 100
execute if score #rg_zonweeb_main switch.data matches 451.. in switch:game run forceload remove 6010 0 6019 100
execute if score #rg_zonweeb_main switch.data matches 451.. in minecraft:overworld run forceload remove 6020 0 6029 100
execute if score #rg_zonweeb_main switch.data matches 451.. in switch:game run forceload remove 6020 0 6029 100
execute if score #rg_zonweeb_main switch.data matches 451.. in minecraft:overworld run forceload remove 6030 0 6039 100
execute if score #rg_zonweeb_main switch.data matches 451.. in switch:game run forceload remove 6030 0 6039 100
execute if score #rg_zonweeb_main switch.data matches 451.. in minecraft:overworld run forceload remove 6040 0 6049 100
execute if score #rg_zonweeb_main switch.data matches 451.. in switch:game run forceload remove 6040 0 6049 100
execute if score #rg_zonweeb_main switch.data matches 451.. in minecraft:overworld run forceload remove 6050 0 6059 100
execute if score #rg_zonweeb_main switch.data matches 451.. in switch:game run forceload remove 6050 0 6059 100
execute if score #rg_zonweeb_main switch.data matches 451.. in minecraft:overworld run forceload remove 6060 0 6069 100
execute if score #rg_zonweeb_main switch.data matches 451.. in switch:game run forceload remove 6060 0 6069 100
execute if score #rg_zonweeb_main switch.data matches 451.. in minecraft:overworld run forceload remove 6070 0 6079 100
execute if score #rg_zonweeb_main switch.data matches 451.. in switch:game run forceload remove 6070 0 6079 100
execute if score #rg_zonweeb_main switch.data matches 451.. in minecraft:overworld run forceload remove 6080 0 6089 100
execute if score #rg_zonweeb_main switch.data matches 451.. in switch:game run forceload remove 6080 0 6089 100
execute if score #rg_zonweeb_main switch.data matches 451.. in minecraft:overworld run forceload remove 6090 0 6100 100
execute if score #rg_zonweeb_main switch.data matches 451.. in switch:game run forceload remove 6090 0 6100 100

execute if score #rg_zonweeb_main switch.data matches 451.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Zonweeb Main","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"22","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_zonweeb_main switch.data matches 451.. run function switch:engine/log_message/apply {message:"Map `Zonweeb Main` just regenerated!"}

execute if score #rg_zonweeb_main switch.data matches 451.. run scoreboard players reset #rg_zonweeb_main switch.data
execute if score #rg_zonweeb_main switch.data matches 1.. run schedule function switch:maps/survival/zonweeb_main/regenerate 1t

