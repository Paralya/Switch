
#> switch:maps/survival/laser_game/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/laser_game/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_laser_game switch.data 1
execute if score #rg_laser_game switch.data matches 1 run data modify storage switch:maps to_regenerate.laser_game set value 2b
execute if score #rg_laser_game switch.data matches 1 in minecraft:overworld run forceload add 2000 -2000 2009 -1948
execute if score #rg_laser_game switch.data matches 1 in switch:game run forceload add 2000 -2000 2009 -1948
execute if score #rg_laser_game switch.data matches 1 in minecraft:overworld run forceload add 2010 -2000 2020 -1948
execute if score #rg_laser_game switch.data matches 1 in switch:game run forceload add 2010 -2000 2020 -1948
execute if score #rg_laser_game switch.data matches 1 in minecraft:overworld run forceload add 2021 -2000 2030 -1948
execute if score #rg_laser_game switch.data matches 1 in switch:game run forceload add 2021 -2000 2030 -1948
execute if score #rg_laser_game switch.data matches 1 in minecraft:overworld run forceload add 2031 -2000 2041 -1948
execute if score #rg_laser_game switch.data matches 1 in switch:game run forceload add 2031 -2000 2041 -1948
execute if score #rg_laser_game switch.data matches 1 in minecraft:overworld run forceload add 2042 -2000 2052 -1948
execute if score #rg_laser_game switch.data matches 1 in switch:game run forceload add 2042 -2000 2052 -1948

execute if score #rg_laser_game switch.data matches 1 run scoreboard players set #rg_laser_game_y switch.data 100
execute if score #rg_laser_game switch.data matches 1 run scoreboard players set #rg_laser_game_mod switch.data 0
execute if score #rg_laser_game switch.data matches ..220 summon marker run function switch:maps/survival/laser_game/regeneration_on_marker

execute if score #rg_laser_game switch.data matches 221.. in switch:game run kill @e[type=item,x=2026,y=100,z=-1974,distance=..1000]
execute if score #rg_laser_game switch.data matches 221.. run data remove storage switch:maps to_regenerate.laser_game

execute if score #rg_laser_game switch.data matches 221.. in minecraft:overworld run forceload remove 2000 -2000 2009 -1948
execute if score #rg_laser_game switch.data matches 221.. in switch:game run forceload remove 2000 -2000 2009 -1948
execute if score #rg_laser_game switch.data matches 221.. in minecraft:overworld run forceload remove 2010 -2000 2020 -1948
execute if score #rg_laser_game switch.data matches 221.. in switch:game run forceload remove 2010 -2000 2020 -1948
execute if score #rg_laser_game switch.data matches 221.. in minecraft:overworld run forceload remove 2021 -2000 2030 -1948
execute if score #rg_laser_game switch.data matches 221.. in switch:game run forceload remove 2021 -2000 2030 -1948
execute if score #rg_laser_game switch.data matches 221.. in minecraft:overworld run forceload remove 2031 -2000 2041 -1948
execute if score #rg_laser_game switch.data matches 221.. in switch:game run forceload remove 2031 -2000 2041 -1948
execute if score #rg_laser_game switch.data matches 221.. in minecraft:overworld run forceload remove 2042 -2000 2052 -1948
execute if score #rg_laser_game switch.data matches 221.. in switch:game run forceload remove 2042 -2000 2052 -1948

execute if score #rg_laser_game switch.data matches 221.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"LaserGame51 (2010 IRL)","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"11","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_laser_game switch.data matches 221.. run function switch:engine/log_message/apply {message:"Map `LaserGame51 (2010 IRL)` just regenerated!"}

execute if score #rg_laser_game switch.data matches 221.. run scoreboard players reset #rg_laser_game switch.data
execute if score #rg_laser_game switch.data matches 1.. run schedule function switch:maps/survival/laser_game/regenerate 1t

