
#> switch:maps/survival/friends_pvpbox_end/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/friends_pvpbox_end/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_friends_pvpbox_end switch.data 1
execute if score #rg_friends_pvpbox_end switch.data matches 1 run data modify storage switch:maps to_regenerate.friends_pvpbox_end set value 2b
execute if score #rg_friends_pvpbox_end switch.data matches 1 in minecraft:overworld run forceload add 0 4000 9 4090
execute if score #rg_friends_pvpbox_end switch.data matches 1 in switch:game run forceload add 0 4000 9 4090
execute if score #rg_friends_pvpbox_end switch.data matches 1 in minecraft:overworld run forceload add 10 4000 19 4090
execute if score #rg_friends_pvpbox_end switch.data matches 1 in switch:game run forceload add 10 4000 19 4090
execute if score #rg_friends_pvpbox_end switch.data matches 1 in minecraft:overworld run forceload add 20 4000 29 4090
execute if score #rg_friends_pvpbox_end switch.data matches 1 in switch:game run forceload add 20 4000 29 4090
execute if score #rg_friends_pvpbox_end switch.data matches 1 in minecraft:overworld run forceload add 30 4000 39 4090
execute if score #rg_friends_pvpbox_end switch.data matches 1 in switch:game run forceload add 30 4000 39 4090
execute if score #rg_friends_pvpbox_end switch.data matches 1 in minecraft:overworld run forceload add 40 4000 50 4090
execute if score #rg_friends_pvpbox_end switch.data matches 1 in switch:game run forceload add 40 4000 50 4090
execute if score #rg_friends_pvpbox_end switch.data matches 1 in minecraft:overworld run forceload add 51 4000 60 4090
execute if score #rg_friends_pvpbox_end switch.data matches 1 in switch:game run forceload add 51 4000 60 4090
execute if score #rg_friends_pvpbox_end switch.data matches 1 in minecraft:overworld run forceload add 61 4000 70 4090
execute if score #rg_friends_pvpbox_end switch.data matches 1 in switch:game run forceload add 61 4000 70 4090
execute if score #rg_friends_pvpbox_end switch.data matches 1 in minecraft:overworld run forceload add 71 4000 80 4090
execute if score #rg_friends_pvpbox_end switch.data matches 1 in switch:game run forceload add 71 4000 80 4090
execute if score #rg_friends_pvpbox_end switch.data matches 1 in minecraft:overworld run forceload add 81 4000 91 4090
execute if score #rg_friends_pvpbox_end switch.data matches 1 in switch:game run forceload add 81 4000 91 4090

execute if score #rg_friends_pvpbox_end switch.data matches 1 run scoreboard players set #rg_friends_pvpbox_end_y switch.data 100
execute if score #rg_friends_pvpbox_end switch.data matches 1 run scoreboard players set #rg_friends_pvpbox_end_mod switch.data 0
execute if score #rg_friends_pvpbox_end switch.data matches ..306 summon marker run function switch:maps/survival/friends_pvpbox_end/regeneration_on_marker

execute if score #rg_friends_pvpbox_end switch.data matches 307.. in switch:game run kill @e[type=item,x=45,y=100,z=4045,distance=..1000]
execute if score #rg_friends_pvpbox_end switch.data matches 307.. run data remove storage switch:maps to_regenerate.friends_pvpbox_end

execute if score #rg_friends_pvpbox_end switch.data matches 307.. in minecraft:overworld run forceload remove 0 4000 9 4090
execute if score #rg_friends_pvpbox_end switch.data matches 307.. in switch:game run forceload remove 0 4000 9 4090
execute if score #rg_friends_pvpbox_end switch.data matches 307.. in minecraft:overworld run forceload remove 10 4000 19 4090
execute if score #rg_friends_pvpbox_end switch.data matches 307.. in switch:game run forceload remove 10 4000 19 4090
execute if score #rg_friends_pvpbox_end switch.data matches 307.. in minecraft:overworld run forceload remove 20 4000 29 4090
execute if score #rg_friends_pvpbox_end switch.data matches 307.. in switch:game run forceload remove 20 4000 29 4090
execute if score #rg_friends_pvpbox_end switch.data matches 307.. in minecraft:overworld run forceload remove 30 4000 39 4090
execute if score #rg_friends_pvpbox_end switch.data matches 307.. in switch:game run forceload remove 30 4000 39 4090
execute if score #rg_friends_pvpbox_end switch.data matches 307.. in minecraft:overworld run forceload remove 40 4000 50 4090
execute if score #rg_friends_pvpbox_end switch.data matches 307.. in switch:game run forceload remove 40 4000 50 4090
execute if score #rg_friends_pvpbox_end switch.data matches 307.. in minecraft:overworld run forceload remove 51 4000 60 4090
execute if score #rg_friends_pvpbox_end switch.data matches 307.. in switch:game run forceload remove 51 4000 60 4090
execute if score #rg_friends_pvpbox_end switch.data matches 307.. in minecraft:overworld run forceload remove 61 4000 70 4090
execute if score #rg_friends_pvpbox_end switch.data matches 307.. in switch:game run forceload remove 61 4000 70 4090
execute if score #rg_friends_pvpbox_end switch.data matches 307.. in minecraft:overworld run forceload remove 71 4000 80 4090
execute if score #rg_friends_pvpbox_end switch.data matches 307.. in switch:game run forceload remove 71 4000 80 4090
execute if score #rg_friends_pvpbox_end switch.data matches 307.. in minecraft:overworld run forceload remove 81 4000 91 4090
execute if score #rg_friends_pvpbox_end switch.data matches 307.. in switch:game run forceload remove 81 4000 91 4090

execute if score #rg_friends_pvpbox_end switch.data matches 307.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"FriendsCube PvPbox End","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"15","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_friends_pvpbox_end switch.data matches 307.. run function switch:engine/log_message/apply {message:"Map `FriendsCube PvPbox End` just regenerated!"}

execute if score #rg_friends_pvpbox_end switch.data matches 307.. run scoreboard players reset #rg_friends_pvpbox_end switch.data
execute if score #rg_friends_pvpbox_end switch.data matches 1.. run schedule function switch:maps/survival/friends_pvpbox_end/regenerate 1t

