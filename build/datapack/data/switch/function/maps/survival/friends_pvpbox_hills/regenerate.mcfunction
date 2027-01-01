
#> switch:maps/survival/friends_pvpbox_hills/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/friends_pvpbox_hills/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_friends_pvpbox_hills switch.data 1
execute if score #rg_friends_pvpbox_hills switch.data matches 1 run data modify storage switch:maps to_regenerate.friends_pvpbox_hills set value 2b
execute if score #rg_friends_pvpbox_hills switch.data matches 1 in minecraft:overworld run forceload add 2000 4000 2009 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 1 in switch:game run forceload add 2000 4000 2009 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 1 in minecraft:overworld run forceload add 2010 4000 2019 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 1 in switch:game run forceload add 2010 4000 2019 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 1 in minecraft:overworld run forceload add 2020 4000 2029 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 1 in switch:game run forceload add 2020 4000 2029 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 1 in minecraft:overworld run forceload add 2030 4000 2039 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 1 in switch:game run forceload add 2030 4000 2039 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 1 in minecraft:overworld run forceload add 2040 4000 2049 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 1 in switch:game run forceload add 2040 4000 2049 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 1 in minecraft:overworld run forceload add 2050 4000 2059 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 1 in switch:game run forceload add 2050 4000 2059 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 1 in minecraft:overworld run forceload add 2060 4000 2069 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 1 in switch:game run forceload add 2060 4000 2069 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 1 in minecraft:overworld run forceload add 2070 4000 2079 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 1 in switch:game run forceload add 2070 4000 2079 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 1 in minecraft:overworld run forceload add 2080 4000 2090 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 1 in switch:game run forceload add 2080 4000 2090 4090

execute if score #rg_friends_pvpbox_hills switch.data matches 1 run scoreboard players set #rg_friends_pvpbox_hills_y switch.data 100
execute if score #rg_friends_pvpbox_hills switch.data matches 1 run scoreboard players set #rg_friends_pvpbox_hills_mod switch.data 0
execute if score #rg_friends_pvpbox_hills switch.data matches ..612 summon marker run function switch:maps/survival/friends_pvpbox_hills/regeneration_on_marker

execute if score #rg_friends_pvpbox_hills switch.data matches 613.. in switch:game run kill @e[type=item,x=2045,y=100,z=4045,distance=..1000]
execute if score #rg_friends_pvpbox_hills switch.data matches 613.. run data remove storage switch:maps to_regenerate.friends_pvpbox_hills

execute if score #rg_friends_pvpbox_hills switch.data matches 613.. in minecraft:overworld run forceload remove 2000 4000 2009 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 613.. in switch:game run forceload remove 2000 4000 2009 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 613.. in minecraft:overworld run forceload remove 2010 4000 2019 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 613.. in switch:game run forceload remove 2010 4000 2019 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 613.. in minecraft:overworld run forceload remove 2020 4000 2029 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 613.. in switch:game run forceload remove 2020 4000 2029 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 613.. in minecraft:overworld run forceload remove 2030 4000 2039 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 613.. in switch:game run forceload remove 2030 4000 2039 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 613.. in minecraft:overworld run forceload remove 2040 4000 2049 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 613.. in switch:game run forceload remove 2040 4000 2049 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 613.. in minecraft:overworld run forceload remove 2050 4000 2059 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 613.. in switch:game run forceload remove 2050 4000 2059 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 613.. in minecraft:overworld run forceload remove 2060 4000 2069 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 613.. in switch:game run forceload remove 2060 4000 2069 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 613.. in minecraft:overworld run forceload remove 2070 4000 2079 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 613.. in switch:game run forceload remove 2070 4000 2079 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 613.. in minecraft:overworld run forceload remove 2080 4000 2090 4090
execute if score #rg_friends_pvpbox_hills switch.data matches 613.. in switch:game run forceload remove 2080 4000 2090 4090

execute if score #rg_friends_pvpbox_hills switch.data matches 613.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"FriendsCube PvPbox Hills","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"30","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_friends_pvpbox_hills switch.data matches 613.. run function switch:engine/log_message/apply {message:"Map `FriendsCube PvPbox Hills` just regenerated!"}

execute if score #rg_friends_pvpbox_hills switch.data matches 613.. run scoreboard players reset #rg_friends_pvpbox_hills switch.data
execute if score #rg_friends_pvpbox_hills switch.data matches 1.. run schedule function switch:maps/survival/friends_pvpbox_hills/regenerate 1t

