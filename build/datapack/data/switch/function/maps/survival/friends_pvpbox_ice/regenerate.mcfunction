
#> switch:maps/survival/friends_pvpbox_ice/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/friends_pvpbox_ice/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_friends_pvpbox_ice switch.data 1
execute if score #rg_friends_pvpbox_ice switch.data matches 1 run data modify storage switch:maps to_regenerate.friends_pvpbox_ice set value 2b
execute if score #rg_friends_pvpbox_ice switch.data matches 1 in minecraft:overworld run forceload add 4000 4000 4010 4065
execute if score #rg_friends_pvpbox_ice switch.data matches 1 in switch:game run forceload add 4000 4000 4010 4065
execute if score #rg_friends_pvpbox_ice switch.data matches 1 in minecraft:overworld run forceload add 4011 4000 4021 4065
execute if score #rg_friends_pvpbox_ice switch.data matches 1 in switch:game run forceload add 4011 4000 4021 4065
execute if score #rg_friends_pvpbox_ice switch.data matches 1 in minecraft:overworld run forceload add 4022 4000 4031 4065
execute if score #rg_friends_pvpbox_ice switch.data matches 1 in switch:game run forceload add 4022 4000 4031 4065
execute if score #rg_friends_pvpbox_ice switch.data matches 1 in minecraft:overworld run forceload add 4032 4000 4042 4065
execute if score #rg_friends_pvpbox_ice switch.data matches 1 in switch:game run forceload add 4032 4000 4042 4065
execute if score #rg_friends_pvpbox_ice switch.data matches 1 in minecraft:overworld run forceload add 4043 4000 4053 4065
execute if score #rg_friends_pvpbox_ice switch.data matches 1 in switch:game run forceload add 4043 4000 4053 4065
execute if score #rg_friends_pvpbox_ice switch.data matches 1 in minecraft:overworld run forceload add 4054 4000 4065 4065
execute if score #rg_friends_pvpbox_ice switch.data matches 1 in switch:game run forceload add 4054 4000 4065 4065

execute if score #rg_friends_pvpbox_ice switch.data matches 1 run scoreboard players set #rg_friends_pvpbox_ice_y switch.data 100
execute if score #rg_friends_pvpbox_ice switch.data matches 1 run scoreboard players set #rg_friends_pvpbox_ice_mod switch.data 0
execute if score #rg_friends_pvpbox_ice switch.data matches ..258 summon marker run function switch:maps/survival/friends_pvpbox_ice/regeneration_on_marker

execute if score #rg_friends_pvpbox_ice switch.data matches 259.. in switch:game run kill @e[type=item,x=4032,y=100,z=4032,distance=..1000]
execute if score #rg_friends_pvpbox_ice switch.data matches 259.. run data remove storage switch:maps to_regenerate.friends_pvpbox_ice

execute if score #rg_friends_pvpbox_ice switch.data matches 259.. in minecraft:overworld run forceload remove 4000 4000 4010 4065
execute if score #rg_friends_pvpbox_ice switch.data matches 259.. in switch:game run forceload remove 4000 4000 4010 4065
execute if score #rg_friends_pvpbox_ice switch.data matches 259.. in minecraft:overworld run forceload remove 4011 4000 4021 4065
execute if score #rg_friends_pvpbox_ice switch.data matches 259.. in switch:game run forceload remove 4011 4000 4021 4065
execute if score #rg_friends_pvpbox_ice switch.data matches 259.. in minecraft:overworld run forceload remove 4022 4000 4031 4065
execute if score #rg_friends_pvpbox_ice switch.data matches 259.. in switch:game run forceload remove 4022 4000 4031 4065
execute if score #rg_friends_pvpbox_ice switch.data matches 259.. in minecraft:overworld run forceload remove 4032 4000 4042 4065
execute if score #rg_friends_pvpbox_ice switch.data matches 259.. in switch:game run forceload remove 4032 4000 4042 4065
execute if score #rg_friends_pvpbox_ice switch.data matches 259.. in minecraft:overworld run forceload remove 4043 4000 4053 4065
execute if score #rg_friends_pvpbox_ice switch.data matches 259.. in switch:game run forceload remove 4043 4000 4053 4065
execute if score #rg_friends_pvpbox_ice switch.data matches 259.. in minecraft:overworld run forceload remove 4054 4000 4065 4065
execute if score #rg_friends_pvpbox_ice switch.data matches 259.. in switch:game run forceload remove 4054 4000 4065 4065

execute if score #rg_friends_pvpbox_ice switch.data matches 259.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"FriendsCube PvPbox Ice","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"12","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_friends_pvpbox_ice switch.data matches 259.. run function switch:engine/log_message/apply {message:"Map `FriendsCube PvPbox Ice` just regenerated!"}

execute if score #rg_friends_pvpbox_ice switch.data matches 259.. run scoreboard players reset #rg_friends_pvpbox_ice switch.data
execute if score #rg_friends_pvpbox_ice switch.data matches 1.. run schedule function switch:maps/survival/friends_pvpbox_ice/regenerate 1t

