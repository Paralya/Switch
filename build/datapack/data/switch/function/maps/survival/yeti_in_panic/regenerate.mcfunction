
#> switch:maps/survival/yeti_in_panic/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/yeti_in_panic/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_yeti_in_panic switch.data 1
execute if score #rg_yeti_in_panic switch.data matches 1 run data modify storage switch:maps to_regenerate.yeti_in_panic set value 2b
execute if score #rg_yeti_in_panic switch.data matches 1 in minecraft:overworld run forceload add 4000 -12000 4010 -11930
execute if score #rg_yeti_in_panic switch.data matches 1 in switch:game run forceload add 4000 -12000 4010 -11930
execute if score #rg_yeti_in_panic switch.data matches 1 in minecraft:overworld run forceload add 4011 -12000 4021 -11930
execute if score #rg_yeti_in_panic switch.data matches 1 in switch:game run forceload add 4011 -12000 4021 -11930
execute if score #rg_yeti_in_panic switch.data matches 1 in minecraft:overworld run forceload add 4022 -12000 4032 -11930
execute if score #rg_yeti_in_panic switch.data matches 1 in switch:game run forceload add 4022 -12000 4032 -11930
execute if score #rg_yeti_in_panic switch.data matches 1 in minecraft:overworld run forceload add 4033 -12000 4043 -11930
execute if score #rg_yeti_in_panic switch.data matches 1 in switch:game run forceload add 4033 -12000 4043 -11930
execute if score #rg_yeti_in_panic switch.data matches 1 in minecraft:overworld run forceload add 4044 -12000 4054 -11930
execute if score #rg_yeti_in_panic switch.data matches 1 in switch:game run forceload add 4044 -12000 4054 -11930
execute if score #rg_yeti_in_panic switch.data matches 1 in minecraft:overworld run forceload add 4055 -12000 4065 -11930
execute if score #rg_yeti_in_panic switch.data matches 1 in switch:game run forceload add 4055 -12000 4065 -11930
execute if score #rg_yeti_in_panic switch.data matches 1 in minecraft:overworld run forceload add 4066 -12000 4077 -11930
execute if score #rg_yeti_in_panic switch.data matches 1 in switch:game run forceload add 4066 -12000 4077 -11930

execute if score #rg_yeti_in_panic switch.data matches 1 run scoreboard players set #rg_yeti_in_panic_y switch.data 100
execute if score #rg_yeti_in_panic switch.data matches 1 run scoreboard players set #rg_yeti_in_panic_mod switch.data 0
execute if score #rg_yeti_in_panic switch.data matches ..476 summon marker run function switch:maps/survival/yeti_in_panic/regeneration_on_marker

execute if score #rg_yeti_in_panic switch.data matches 477.. in switch:game run kill @e[type=item,x=4038,y=100,z=-11965,distance=..1000]
execute if score #rg_yeti_in_panic switch.data matches 477.. run data remove storage switch:maps to_regenerate.yeti_in_panic

execute if score #rg_yeti_in_panic switch.data matches 477.. in minecraft:overworld run forceload remove 4000 -12000 4010 -11930
execute if score #rg_yeti_in_panic switch.data matches 477.. in switch:game run forceload remove 4000 -12000 4010 -11930
execute if score #rg_yeti_in_panic switch.data matches 477.. in minecraft:overworld run forceload remove 4011 -12000 4021 -11930
execute if score #rg_yeti_in_panic switch.data matches 477.. in switch:game run forceload remove 4011 -12000 4021 -11930
execute if score #rg_yeti_in_panic switch.data matches 477.. in minecraft:overworld run forceload remove 4022 -12000 4032 -11930
execute if score #rg_yeti_in_panic switch.data matches 477.. in switch:game run forceload remove 4022 -12000 4032 -11930
execute if score #rg_yeti_in_panic switch.data matches 477.. in minecraft:overworld run forceload remove 4033 -12000 4043 -11930
execute if score #rg_yeti_in_panic switch.data matches 477.. in switch:game run forceload remove 4033 -12000 4043 -11930
execute if score #rg_yeti_in_panic switch.data matches 477.. in minecraft:overworld run forceload remove 4044 -12000 4054 -11930
execute if score #rg_yeti_in_panic switch.data matches 477.. in switch:game run forceload remove 4044 -12000 4054 -11930
execute if score #rg_yeti_in_panic switch.data matches 477.. in minecraft:overworld run forceload remove 4055 -12000 4065 -11930
execute if score #rg_yeti_in_panic switch.data matches 477.. in switch:game run forceload remove 4055 -12000 4065 -11930
execute if score #rg_yeti_in_panic switch.data matches 477.. in minecraft:overworld run forceload remove 4066 -12000 4077 -11930
execute if score #rg_yeti_in_panic switch.data matches 477.. in switch:game run forceload remove 4066 -12000 4077 -11930

execute if score #rg_yeti_in_panic switch.data matches 477.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Yeti in Panic","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"23","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_yeti_in_panic switch.data matches 477.. run function switch:engine/log_message/apply {message:"Map `Yeti in Panic` just regenerated!"}

execute if score #rg_yeti_in_panic switch.data matches 477.. run scoreboard players reset #rg_yeti_in_panic switch.data
execute if score #rg_yeti_in_panic switch.data matches 1.. run schedule function switch:maps/survival/yeti_in_panic/regenerate 1t

