
#> switch:maps/survival/octogone_nether_ice/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/octogone_nether_ice/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_octogone_nether_ice switch.data 1
execute if score #rg_octogone_nether_ice switch.data matches 1 run data modify storage switch:maps to_regenerate.octogone_nether_ice set value 2b
execute if score #rg_octogone_nether_ice switch.data matches 1 in minecraft:overworld run forceload add 8000 -12000 8009 -11920
execute if score #rg_octogone_nether_ice switch.data matches 1 in switch:game run forceload add 8000 -12000 8009 -11920
execute if score #rg_octogone_nether_ice switch.data matches 1 in minecraft:overworld run forceload add 8010 -12000 8019 -11920
execute if score #rg_octogone_nether_ice switch.data matches 1 in switch:game run forceload add 8010 -12000 8019 -11920
execute if score #rg_octogone_nether_ice switch.data matches 1 in minecraft:overworld run forceload add 8020 -12000 8029 -11920
execute if score #rg_octogone_nether_ice switch.data matches 1 in switch:game run forceload add 8020 -12000 8029 -11920
execute if score #rg_octogone_nether_ice switch.data matches 1 in minecraft:overworld run forceload add 8030 -12000 8039 -11920
execute if score #rg_octogone_nether_ice switch.data matches 1 in switch:game run forceload add 8030 -12000 8039 -11920
execute if score #rg_octogone_nether_ice switch.data matches 1 in minecraft:overworld run forceload add 8040 -12000 8049 -11920
execute if score #rg_octogone_nether_ice switch.data matches 1 in switch:game run forceload add 8040 -12000 8049 -11920
execute if score #rg_octogone_nether_ice switch.data matches 1 in minecraft:overworld run forceload add 8050 -12000 8059 -11920
execute if score #rg_octogone_nether_ice switch.data matches 1 in switch:game run forceload add 8050 -12000 8059 -11920
execute if score #rg_octogone_nether_ice switch.data matches 1 in minecraft:overworld run forceload add 8060 -12000 8069 -11920
execute if score #rg_octogone_nether_ice switch.data matches 1 in switch:game run forceload add 8060 -12000 8069 -11920
execute if score #rg_octogone_nether_ice switch.data matches 1 in minecraft:overworld run forceload add 8070 -12000 8080 -11920
execute if score #rg_octogone_nether_ice switch.data matches 1 in switch:game run forceload add 8070 -12000 8080 -11920

execute if score #rg_octogone_nether_ice switch.data matches 1 run scoreboard players set #rg_octogone_nether_ice_y switch.data 100
execute if score #rg_octogone_nether_ice switch.data matches 1 run scoreboard players set #rg_octogone_nether_ice_mod switch.data 0
execute if score #rg_octogone_nether_ice switch.data matches ..504 summon marker run function switch:maps/survival/octogone_nether_ice/regeneration_on_marker

execute if score #rg_octogone_nether_ice switch.data matches 505.. in switch:game run kill @e[type=item,x=8040,y=100,z=-11960,distance=..1000]
execute if score #rg_octogone_nether_ice switch.data matches 505.. run data remove storage switch:maps to_regenerate.octogone_nether_ice

execute if score #rg_octogone_nether_ice switch.data matches 505.. in minecraft:overworld run forceload remove 8000 -12000 8009 -11920
execute if score #rg_octogone_nether_ice switch.data matches 505.. in switch:game run forceload remove 8000 -12000 8009 -11920
execute if score #rg_octogone_nether_ice switch.data matches 505.. in minecraft:overworld run forceload remove 8010 -12000 8019 -11920
execute if score #rg_octogone_nether_ice switch.data matches 505.. in switch:game run forceload remove 8010 -12000 8019 -11920
execute if score #rg_octogone_nether_ice switch.data matches 505.. in minecraft:overworld run forceload remove 8020 -12000 8029 -11920
execute if score #rg_octogone_nether_ice switch.data matches 505.. in switch:game run forceload remove 8020 -12000 8029 -11920
execute if score #rg_octogone_nether_ice switch.data matches 505.. in minecraft:overworld run forceload remove 8030 -12000 8039 -11920
execute if score #rg_octogone_nether_ice switch.data matches 505.. in switch:game run forceload remove 8030 -12000 8039 -11920
execute if score #rg_octogone_nether_ice switch.data matches 505.. in minecraft:overworld run forceload remove 8040 -12000 8049 -11920
execute if score #rg_octogone_nether_ice switch.data matches 505.. in switch:game run forceload remove 8040 -12000 8049 -11920
execute if score #rg_octogone_nether_ice switch.data matches 505.. in minecraft:overworld run forceload remove 8050 -12000 8059 -11920
execute if score #rg_octogone_nether_ice switch.data matches 505.. in switch:game run forceload remove 8050 -12000 8059 -11920
execute if score #rg_octogone_nether_ice switch.data matches 505.. in minecraft:overworld run forceload remove 8060 -12000 8069 -11920
execute if score #rg_octogone_nether_ice switch.data matches 505.. in switch:game run forceload remove 8060 -12000 8069 -11920
execute if score #rg_octogone_nether_ice switch.data matches 505.. in minecraft:overworld run forceload remove 8070 -12000 8080 -11920
execute if score #rg_octogone_nether_ice switch.data matches 505.. in switch:game run forceload remove 8070 -12000 8080 -11920

execute if score #rg_octogone_nether_ice switch.data matches 505.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Octogone Nether Ice","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"25","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_octogone_nether_ice switch.data matches 505.. run function switch:engine/log_message/apply {message:"Map `Octogone Nether Ice` just regenerated!"}

execute if score #rg_octogone_nether_ice switch.data matches 505.. run scoreboard players reset #rg_octogone_nether_ice switch.data
execute if score #rg_octogone_nether_ice switch.data matches 1.. run schedule function switch:maps/survival/octogone_nether_ice/regenerate 1t

