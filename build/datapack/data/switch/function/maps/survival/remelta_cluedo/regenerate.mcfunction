
#> switch:maps/survival/remelta_cluedo/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/remelta_cluedo/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_remelta_cluedo switch.data 1
execute if score #rg_remelta_cluedo switch.data matches 1 run data modify storage switch:maps to_regenerate.remelta_cluedo set value 2b
execute if score #rg_remelta_cluedo switch.data matches 1 in minecraft:overworld run forceload add 10000 -6000 10012 -5934
execute if score #rg_remelta_cluedo switch.data matches 1 in switch:game run forceload add 10000 -6000 10012 -5934
execute if score #rg_remelta_cluedo switch.data matches 1 in minecraft:overworld run forceload add 10013 -6000 10024 -5934
execute if score #rg_remelta_cluedo switch.data matches 1 in switch:game run forceload add 10013 -6000 10024 -5934
execute if score #rg_remelta_cluedo switch.data matches 1 in minecraft:overworld run forceload add 10025 -6000 10037 -5934
execute if score #rg_remelta_cluedo switch.data matches 1 in switch:game run forceload add 10025 -6000 10037 -5934
execute if score #rg_remelta_cluedo switch.data matches 1 in minecraft:overworld run forceload add 10038 -6000 10050 -5934
execute if score #rg_remelta_cluedo switch.data matches 1 in switch:game run forceload add 10038 -6000 10050 -5934
execute if score #rg_remelta_cluedo switch.data matches 1 in minecraft:overworld run forceload add 10051 -6000 10063 -5934
execute if score #rg_remelta_cluedo switch.data matches 1 in switch:game run forceload add 10051 -6000 10063 -5934
execute if score #rg_remelta_cluedo switch.data matches 1 in minecraft:overworld run forceload add 10064 -6000 10075 -5934
execute if score #rg_remelta_cluedo switch.data matches 1 in switch:game run forceload add 10064 -6000 10075 -5934
execute if score #rg_remelta_cluedo switch.data matches 1 in minecraft:overworld run forceload add 10076 -6000 10089 -5934
execute if score #rg_remelta_cluedo switch.data matches 1 in switch:game run forceload add 10076 -6000 10089 -5934

execute if score #rg_remelta_cluedo switch.data matches 1 run scoreboard players set #rg_remelta_cluedo_y switch.data 100
execute if score #rg_remelta_cluedo switch.data matches 1 run scoreboard players set #rg_remelta_cluedo_mod switch.data 0
execute if score #rg_remelta_cluedo switch.data matches ..301 summon marker run function switch:maps/survival/remelta_cluedo/regeneration_on_marker

execute if score #rg_remelta_cluedo switch.data matches 302.. in switch:game run kill @e[type=item,x=10044,y=100,z=-5967,distance=..1000]
execute if score #rg_remelta_cluedo switch.data matches 302.. run data remove storage switch:maps to_regenerate.remelta_cluedo

execute if score #rg_remelta_cluedo switch.data matches 302.. in minecraft:overworld run forceload remove 10000 -6000 10012 -5934
execute if score #rg_remelta_cluedo switch.data matches 302.. in switch:game run forceload remove 10000 -6000 10012 -5934
execute if score #rg_remelta_cluedo switch.data matches 302.. in minecraft:overworld run forceload remove 10013 -6000 10024 -5934
execute if score #rg_remelta_cluedo switch.data matches 302.. in switch:game run forceload remove 10013 -6000 10024 -5934
execute if score #rg_remelta_cluedo switch.data matches 302.. in minecraft:overworld run forceload remove 10025 -6000 10037 -5934
execute if score #rg_remelta_cluedo switch.data matches 302.. in switch:game run forceload remove 10025 -6000 10037 -5934
execute if score #rg_remelta_cluedo switch.data matches 302.. in minecraft:overworld run forceload remove 10038 -6000 10050 -5934
execute if score #rg_remelta_cluedo switch.data matches 302.. in switch:game run forceload remove 10038 -6000 10050 -5934
execute if score #rg_remelta_cluedo switch.data matches 302.. in minecraft:overworld run forceload remove 10051 -6000 10063 -5934
execute if score #rg_remelta_cluedo switch.data matches 302.. in switch:game run forceload remove 10051 -6000 10063 -5934
execute if score #rg_remelta_cluedo switch.data matches 302.. in minecraft:overworld run forceload remove 10064 -6000 10075 -5934
execute if score #rg_remelta_cluedo switch.data matches 302.. in switch:game run forceload remove 10064 -6000 10075 -5934
execute if score #rg_remelta_cluedo switch.data matches 302.. in minecraft:overworld run forceload remove 10076 -6000 10089 -5934
execute if score #rg_remelta_cluedo switch.data matches 302.. in switch:game run forceload remove 10076 -6000 10089 -5934

execute if score #rg_remelta_cluedo switch.data matches 302.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Cluedo","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"15","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_remelta_cluedo switch.data matches 302.. run function switch:engine/log_message/apply {message:"Map `Cluedo` just regenerated!"}

execute if score #rg_remelta_cluedo switch.data matches 302.. run scoreboard players reset #rg_remelta_cluedo switch.data
execute if score #rg_remelta_cluedo switch.data matches 1.. run schedule function switch:maps/survival/remelta_cluedo/regenerate 1t

