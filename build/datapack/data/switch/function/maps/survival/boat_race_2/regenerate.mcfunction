
#> switch:maps/survival/boat_race_2/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/boat_race_2/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_boat_race_2 switch.data 1
execute if score #rg_boat_race_2 switch.data matches 1 run data modify storage switch:maps to_regenerate.boat_race_2 set value 2b
execute if score #rg_boat_race_2 switch.data matches 1 in minecraft:overworld run forceload add -8000 -6000 -7992 -5877
execute if score #rg_boat_race_2 switch.data matches 1 in switch:game run forceload add -8000 -6000 -7992 -5877
execute if score #rg_boat_race_2 switch.data matches 1 in minecraft:overworld run forceload add -7991 -6000 -7983 -5877
execute if score #rg_boat_race_2 switch.data matches 1 in switch:game run forceload add -7991 -6000 -7983 -5877
execute if score #rg_boat_race_2 switch.data matches 1 in minecraft:overworld run forceload add -7982 -6000 -7974 -5877
execute if score #rg_boat_race_2 switch.data matches 1 in switch:game run forceload add -7982 -6000 -7974 -5877
execute if score #rg_boat_race_2 switch.data matches 1 in minecraft:overworld run forceload add -7973 -6000 -7965 -5877
execute if score #rg_boat_race_2 switch.data matches 1 in switch:game run forceload add -7973 -6000 -7965 -5877
execute if score #rg_boat_race_2 switch.data matches 1 in minecraft:overworld run forceload add -7964 -6000 -7956 -5877
execute if score #rg_boat_race_2 switch.data matches 1 in switch:game run forceload add -7964 -6000 -7956 -5877
execute if score #rg_boat_race_2 switch.data matches 1 in minecraft:overworld run forceload add -7955 -6000 -7947 -5877
execute if score #rg_boat_race_2 switch.data matches 1 in switch:game run forceload add -7955 -6000 -7947 -5877
execute if score #rg_boat_race_2 switch.data matches 1 in minecraft:overworld run forceload add -7946 -6000 -7938 -5877
execute if score #rg_boat_race_2 switch.data matches 1 in switch:game run forceload add -7946 -6000 -7938 -5877
execute if score #rg_boat_race_2 switch.data matches 1 in minecraft:overworld run forceload add -7937 -6000 -7929 -5877
execute if score #rg_boat_race_2 switch.data matches 1 in switch:game run forceload add -7937 -6000 -7929 -5877
execute if score #rg_boat_race_2 switch.data matches 1 in minecraft:overworld run forceload add -7928 -6000 -7920 -5877
execute if score #rg_boat_race_2 switch.data matches 1 in switch:game run forceload add -7928 -6000 -7920 -5877
execute if score #rg_boat_race_2 switch.data matches 1 in minecraft:overworld run forceload add -7919 -6000 -7911 -5877
execute if score #rg_boat_race_2 switch.data matches 1 in switch:game run forceload add -7919 -6000 -7911 -5877
execute if score #rg_boat_race_2 switch.data matches 1 in minecraft:overworld run forceload add -7910 -6000 -7901 -5877
execute if score #rg_boat_race_2 switch.data matches 1 in switch:game run forceload add -7910 -6000 -7901 -5877

execute if score #rg_boat_race_2 switch.data matches 1 run scoreboard players set #rg_boat_race_2_y switch.data 100
execute if score #rg_boat_race_2 switch.data matches 1 run scoreboard players set #rg_boat_race_2_mod switch.data 0
execute if score #rg_boat_race_2 switch.data matches ..891 summon marker run function switch:maps/survival/boat_race_2/regeneration_on_marker

execute if score #rg_boat_race_2 switch.data matches 892.. in switch:game run kill @e[type=item,x=-7950,y=100,z=-5938,distance=..1000]
execute if score #rg_boat_race_2 switch.data matches 892.. run data remove storage switch:maps to_regenerate.boat_race_2

execute if score #rg_boat_race_2 switch.data matches 892.. in minecraft:overworld run forceload remove -8000 -6000 -7992 -5877
execute if score #rg_boat_race_2 switch.data matches 892.. in switch:game run forceload remove -8000 -6000 -7992 -5877
execute if score #rg_boat_race_2 switch.data matches 892.. in minecraft:overworld run forceload remove -7991 -6000 -7983 -5877
execute if score #rg_boat_race_2 switch.data matches 892.. in switch:game run forceload remove -7991 -6000 -7983 -5877
execute if score #rg_boat_race_2 switch.data matches 892.. in minecraft:overworld run forceload remove -7982 -6000 -7974 -5877
execute if score #rg_boat_race_2 switch.data matches 892.. in switch:game run forceload remove -7982 -6000 -7974 -5877
execute if score #rg_boat_race_2 switch.data matches 892.. in minecraft:overworld run forceload remove -7973 -6000 -7965 -5877
execute if score #rg_boat_race_2 switch.data matches 892.. in switch:game run forceload remove -7973 -6000 -7965 -5877
execute if score #rg_boat_race_2 switch.data matches 892.. in minecraft:overworld run forceload remove -7964 -6000 -7956 -5877
execute if score #rg_boat_race_2 switch.data matches 892.. in switch:game run forceload remove -7964 -6000 -7956 -5877
execute if score #rg_boat_race_2 switch.data matches 892.. in minecraft:overworld run forceload remove -7955 -6000 -7947 -5877
execute if score #rg_boat_race_2 switch.data matches 892.. in switch:game run forceload remove -7955 -6000 -7947 -5877
execute if score #rg_boat_race_2 switch.data matches 892.. in minecraft:overworld run forceload remove -7946 -6000 -7938 -5877
execute if score #rg_boat_race_2 switch.data matches 892.. in switch:game run forceload remove -7946 -6000 -7938 -5877
execute if score #rg_boat_race_2 switch.data matches 892.. in minecraft:overworld run forceload remove -7937 -6000 -7929 -5877
execute if score #rg_boat_race_2 switch.data matches 892.. in switch:game run forceload remove -7937 -6000 -7929 -5877
execute if score #rg_boat_race_2 switch.data matches 892.. in minecraft:overworld run forceload remove -7928 -6000 -7920 -5877
execute if score #rg_boat_race_2 switch.data matches 892.. in switch:game run forceload remove -7928 -6000 -7920 -5877
execute if score #rg_boat_race_2 switch.data matches 892.. in minecraft:overworld run forceload remove -7919 -6000 -7911 -5877
execute if score #rg_boat_race_2 switch.data matches 892.. in switch:game run forceload remove -7919 -6000 -7911 -5877
execute if score #rg_boat_race_2 switch.data matches 892.. in minecraft:overworld run forceload remove -7910 -6000 -7901 -5877
execute if score #rg_boat_race_2 switch.data matches 892.. in switch:game run forceload remove -7910 -6000 -7901 -5877

execute if score #rg_boat_race_2 switch.data matches 892.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Boat Race 2","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"44","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_boat_race_2 switch.data matches 892.. run function switch:engine/log_message/apply {message:"Map `Boat Race 2` just regenerated!"}

execute if score #rg_boat_race_2 switch.data matches 892.. run scoreboard players reset #rg_boat_race_2 switch.data
execute if score #rg_boat_race_2 switch.data matches 1.. run schedule function switch:maps/survival/boat_race_2/regenerate 1t

