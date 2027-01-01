
#> switch:maps/survival/gay_shooter/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/gay_shooter/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_gay_shooter switch.data 1
execute if score #rg_gay_shooter switch.data matches 1 run data modify storage switch:maps to_regenerate.gay_shooter set value 2b
execute if score #rg_gay_shooter switch.data matches 1 in minecraft:overworld run forceload add 10000 -10000 10011 -9942
execute if score #rg_gay_shooter switch.data matches 1 in switch:game run forceload add 10000 -10000 10011 -9942
execute if score #rg_gay_shooter switch.data matches 1 in minecraft:overworld run forceload add 10012 -10000 10022 -9942
execute if score #rg_gay_shooter switch.data matches 1 in switch:game run forceload add 10012 -10000 10022 -9942
execute if score #rg_gay_shooter switch.data matches 1 in minecraft:overworld run forceload add 10023 -10000 10034 -9942
execute if score #rg_gay_shooter switch.data matches 1 in switch:game run forceload add 10023 -10000 10034 -9942
execute if score #rg_gay_shooter switch.data matches 1 in minecraft:overworld run forceload add 10035 -10000 10046 -9942
execute if score #rg_gay_shooter switch.data matches 1 in switch:game run forceload add 10035 -10000 10046 -9942
execute if score #rg_gay_shooter switch.data matches 1 in minecraft:overworld run forceload add 10047 -10000 10057 -9942
execute if score #rg_gay_shooter switch.data matches 1 in switch:game run forceload add 10047 -10000 10057 -9942
execute if score #rg_gay_shooter switch.data matches 1 in minecraft:overworld run forceload add 10058 -10000 10070 -9942
execute if score #rg_gay_shooter switch.data matches 1 in switch:game run forceload add 10058 -10000 10070 -9942

execute if score #rg_gay_shooter switch.data matches 1 run scoreboard players set #rg_gay_shooter_y switch.data 100
execute if score #rg_gay_shooter switch.data matches 1 run scoreboard players set #rg_gay_shooter_mod switch.data 0
execute if score #rg_gay_shooter switch.data matches ..300 summon marker run function switch:maps/survival/gay_shooter/regeneration_on_marker

execute if score #rg_gay_shooter switch.data matches 301.. in switch:game run kill @e[type=item,x=10035,y=100,z=-9971,distance=..1000]
execute if score #rg_gay_shooter switch.data matches 301.. run data remove storage switch:maps to_regenerate.gay_shooter

execute if score #rg_gay_shooter switch.data matches 301.. in minecraft:overworld run forceload remove 10000 -10000 10011 -9942
execute if score #rg_gay_shooter switch.data matches 301.. in switch:game run forceload remove 10000 -10000 10011 -9942
execute if score #rg_gay_shooter switch.data matches 301.. in minecraft:overworld run forceload remove 10012 -10000 10022 -9942
execute if score #rg_gay_shooter switch.data matches 301.. in switch:game run forceload remove 10012 -10000 10022 -9942
execute if score #rg_gay_shooter switch.data matches 301.. in minecraft:overworld run forceload remove 10023 -10000 10034 -9942
execute if score #rg_gay_shooter switch.data matches 301.. in switch:game run forceload remove 10023 -10000 10034 -9942
execute if score #rg_gay_shooter switch.data matches 301.. in minecraft:overworld run forceload remove 10035 -10000 10046 -9942
execute if score #rg_gay_shooter switch.data matches 301.. in switch:game run forceload remove 10035 -10000 10046 -9942
execute if score #rg_gay_shooter switch.data matches 301.. in minecraft:overworld run forceload remove 10047 -10000 10057 -9942
execute if score #rg_gay_shooter switch.data matches 301.. in switch:game run forceload remove 10047 -10000 10057 -9942
execute if score #rg_gay_shooter switch.data matches 301.. in minecraft:overworld run forceload remove 10058 -10000 10070 -9942
execute if score #rg_gay_shooter switch.data matches 301.. in switch:game run forceload remove 10058 -10000 10070 -9942
execute if score #rg_gay_shooter switch.data matches 301.. run function switch:welcome/settle/gay_shooter

execute if score #rg_gay_shooter switch.data matches 301.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Guy Shooter","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"15","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_gay_shooter switch.data matches 301.. run function switch:engine/log_message/apply {message:"Map `Guy Shooter` just regenerated!"}

execute if score #rg_gay_shooter switch.data matches 301.. run scoreboard players reset #rg_gay_shooter switch.data
execute if score #rg_gay_shooter switch.data matches 1.. run schedule function switch:maps/survival/gay_shooter/regenerate 1t

