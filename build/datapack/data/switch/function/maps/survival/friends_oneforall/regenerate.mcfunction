
#> switch:maps/survival/friends_oneforall/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/friends_oneforall/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_friends_oneforall switch.data 1
execute if score #rg_friends_oneforall switch.data matches 1 run data modify storage switch:maps to_regenerate.friends_oneforall set value 2b
execute if score #rg_friends_oneforall switch.data matches 1 in minecraft:overworld run forceload add 4000 -2000 4009 -1952
execute if score #rg_friends_oneforall switch.data matches 1 in switch:game run forceload add 4000 -2000 4009 -1952
execute if score #rg_friends_oneforall switch.data matches 1 in minecraft:overworld run forceload add 4010 -2000 4018 -1952
execute if score #rg_friends_oneforall switch.data matches 1 in switch:game run forceload add 4010 -2000 4018 -1952
execute if score #rg_friends_oneforall switch.data matches 1 in minecraft:overworld run forceload add 4019 -2000 4028 -1952
execute if score #rg_friends_oneforall switch.data matches 1 in switch:game run forceload add 4019 -2000 4028 -1952
execute if score #rg_friends_oneforall switch.data matches 1 in minecraft:overworld run forceload add 4029 -2000 4037 -1952
execute if score #rg_friends_oneforall switch.data matches 1 in switch:game run forceload add 4029 -2000 4037 -1952
execute if score #rg_friends_oneforall switch.data matches 1 in minecraft:overworld run forceload add 4038 -2000 4048 -1952
execute if score #rg_friends_oneforall switch.data matches 1 in switch:game run forceload add 4038 -2000 4048 -1952

execute if score #rg_friends_oneforall switch.data matches 1 run scoreboard players set #rg_friends_oneforall_y switch.data 100
execute if score #rg_friends_oneforall switch.data matches 1 run scoreboard players set #rg_friends_oneforall_mod switch.data 0
execute if score #rg_friends_oneforall switch.data matches ..160 summon marker run function switch:maps/survival/friends_oneforall/regeneration_on_marker

execute if score #rg_friends_oneforall switch.data matches 161.. in switch:game run kill @e[type=item,x=4024,y=100,z=-1976,distance=..1000]
execute if score #rg_friends_oneforall switch.data matches 161.. run data remove storage switch:maps to_regenerate.friends_oneforall

execute if score #rg_friends_oneforall switch.data matches 161.. in minecraft:overworld run forceload remove 4000 -2000 4009 -1952
execute if score #rg_friends_oneforall switch.data matches 161.. in switch:game run forceload remove 4000 -2000 4009 -1952
execute if score #rg_friends_oneforall switch.data matches 161.. in minecraft:overworld run forceload remove 4010 -2000 4018 -1952
execute if score #rg_friends_oneforall switch.data matches 161.. in switch:game run forceload remove 4010 -2000 4018 -1952
execute if score #rg_friends_oneforall switch.data matches 161.. in minecraft:overworld run forceload remove 4019 -2000 4028 -1952
execute if score #rg_friends_oneforall switch.data matches 161.. in switch:game run forceload remove 4019 -2000 4028 -1952
execute if score #rg_friends_oneforall switch.data matches 161.. in minecraft:overworld run forceload remove 4029 -2000 4037 -1952
execute if score #rg_friends_oneforall switch.data matches 161.. in switch:game run forceload remove 4029 -2000 4037 -1952
execute if score #rg_friends_oneforall switch.data matches 161.. in minecraft:overworld run forceload remove 4038 -2000 4048 -1952
execute if score #rg_friends_oneforall switch.data matches 161.. in switch:game run forceload remove 4038 -2000 4048 -1952

execute if score #rg_friends_oneforall switch.data matches 161.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"FriendsCube OneForAll","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"8","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_friends_oneforall switch.data matches 161.. run function switch:engine/log_message/apply {message:"Map `FriendsCube OneForAll` just regenerated!"}

execute if score #rg_friends_oneforall switch.data matches 161.. run scoreboard players reset #rg_friends_oneforall switch.data
execute if score #rg_friends_oneforall switch.data matches 1.. run schedule function switch:maps/survival/friends_oneforall/regenerate 1t

