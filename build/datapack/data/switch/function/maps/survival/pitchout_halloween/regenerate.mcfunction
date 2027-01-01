
#> switch:maps/survival/pitchout_halloween/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/pitchout_halloween/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_pitchout_halloween switch.data 1
execute if score #rg_pitchout_halloween switch.data matches 1 run data modify storage switch:maps to_regenerate.pitchout_halloween set value 2b
execute if score #rg_pitchout_halloween switch.data matches 1 in minecraft:overworld run forceload add 10000 10000 10008 10122
execute if score #rg_pitchout_halloween switch.data matches 1 in switch:game run forceload add 10000 10000 10008 10122
execute if score #rg_pitchout_halloween switch.data matches 1 in minecraft:overworld run forceload add 10009 10000 10018 10122
execute if score #rg_pitchout_halloween switch.data matches 1 in switch:game run forceload add 10009 10000 10018 10122
execute if score #rg_pitchout_halloween switch.data matches 1 in minecraft:overworld run forceload add 10019 10000 10027 10122
execute if score #rg_pitchout_halloween switch.data matches 1 in switch:game run forceload add 10019 10000 10027 10122
execute if score #rg_pitchout_halloween switch.data matches 1 in minecraft:overworld run forceload add 10028 10000 10037 10122
execute if score #rg_pitchout_halloween switch.data matches 1 in switch:game run forceload add 10028 10000 10037 10122
execute if score #rg_pitchout_halloween switch.data matches 1 in minecraft:overworld run forceload add 10038 10000 10046 10122
execute if score #rg_pitchout_halloween switch.data matches 1 in switch:game run forceload add 10038 10000 10046 10122
execute if score #rg_pitchout_halloween switch.data matches 1 in minecraft:overworld run forceload add 10047 10000 10055 10122
execute if score #rg_pitchout_halloween switch.data matches 1 in switch:game run forceload add 10047 10000 10055 10122
execute if score #rg_pitchout_halloween switch.data matches 1 in minecraft:overworld run forceload add 10056 10000 10065 10122
execute if score #rg_pitchout_halloween switch.data matches 1 in switch:game run forceload add 10056 10000 10065 10122
execute if score #rg_pitchout_halloween switch.data matches 1 in minecraft:overworld run forceload add 10066 10000 10074 10122
execute if score #rg_pitchout_halloween switch.data matches 1 in switch:game run forceload add 10066 10000 10074 10122
execute if score #rg_pitchout_halloween switch.data matches 1 in minecraft:overworld run forceload add 10075 10000 10083 10122
execute if score #rg_pitchout_halloween switch.data matches 1 in switch:game run forceload add 10075 10000 10083 10122
execute if score #rg_pitchout_halloween switch.data matches 1 in minecraft:overworld run forceload add 10084 10000 10093 10122
execute if score #rg_pitchout_halloween switch.data matches 1 in switch:game run forceload add 10084 10000 10093 10122
execute if score #rg_pitchout_halloween switch.data matches 1 in minecraft:overworld run forceload add 10094 10000 10102 10122
execute if score #rg_pitchout_halloween switch.data matches 1 in switch:game run forceload add 10094 10000 10102 10122
execute if score #rg_pitchout_halloween switch.data matches 1 in minecraft:overworld run forceload add 10103 10000 10112 10122
execute if score #rg_pitchout_halloween switch.data matches 1 in switch:game run forceload add 10103 10000 10112 10122
execute if score #rg_pitchout_halloween switch.data matches 1 in minecraft:overworld run forceload add 10113 10000 10122 10122
execute if score #rg_pitchout_halloween switch.data matches 1 in switch:game run forceload add 10113 10000 10122 10122

execute if score #rg_pitchout_halloween switch.data matches 1 run scoreboard players set #rg_pitchout_halloween_y switch.data 100
execute if score #rg_pitchout_halloween switch.data matches 1 run scoreboard players set #rg_pitchout_halloween_mod switch.data 0
execute if score #rg_pitchout_halloween switch.data matches ..377 summon marker run function switch:maps/survival/pitchout_halloween/regeneration_on_marker

execute if score #rg_pitchout_halloween switch.data matches 378.. in switch:game run kill @e[type=item,x=10061,y=100,z=10061,distance=..1000]
execute if score #rg_pitchout_halloween switch.data matches 378.. run data remove storage switch:maps to_regenerate.pitchout_halloween

execute if score #rg_pitchout_halloween switch.data matches 378.. in minecraft:overworld run forceload remove 10000 10000 10008 10122
execute if score #rg_pitchout_halloween switch.data matches 378.. in switch:game run forceload remove 10000 10000 10008 10122
execute if score #rg_pitchout_halloween switch.data matches 378.. in minecraft:overworld run forceload remove 10009 10000 10018 10122
execute if score #rg_pitchout_halloween switch.data matches 378.. in switch:game run forceload remove 10009 10000 10018 10122
execute if score #rg_pitchout_halloween switch.data matches 378.. in minecraft:overworld run forceload remove 10019 10000 10027 10122
execute if score #rg_pitchout_halloween switch.data matches 378.. in switch:game run forceload remove 10019 10000 10027 10122
execute if score #rg_pitchout_halloween switch.data matches 378.. in minecraft:overworld run forceload remove 10028 10000 10037 10122
execute if score #rg_pitchout_halloween switch.data matches 378.. in switch:game run forceload remove 10028 10000 10037 10122
execute if score #rg_pitchout_halloween switch.data matches 378.. in minecraft:overworld run forceload remove 10038 10000 10046 10122
execute if score #rg_pitchout_halloween switch.data matches 378.. in switch:game run forceload remove 10038 10000 10046 10122
execute if score #rg_pitchout_halloween switch.data matches 378.. in minecraft:overworld run forceload remove 10047 10000 10055 10122
execute if score #rg_pitchout_halloween switch.data matches 378.. in switch:game run forceload remove 10047 10000 10055 10122
execute if score #rg_pitchout_halloween switch.data matches 378.. in minecraft:overworld run forceload remove 10056 10000 10065 10122
execute if score #rg_pitchout_halloween switch.data matches 378.. in switch:game run forceload remove 10056 10000 10065 10122
execute if score #rg_pitchout_halloween switch.data matches 378.. in minecraft:overworld run forceload remove 10066 10000 10074 10122
execute if score #rg_pitchout_halloween switch.data matches 378.. in switch:game run forceload remove 10066 10000 10074 10122
execute if score #rg_pitchout_halloween switch.data matches 378.. in minecraft:overworld run forceload remove 10075 10000 10083 10122
execute if score #rg_pitchout_halloween switch.data matches 378.. in switch:game run forceload remove 10075 10000 10083 10122
execute if score #rg_pitchout_halloween switch.data matches 378.. in minecraft:overworld run forceload remove 10084 10000 10093 10122
execute if score #rg_pitchout_halloween switch.data matches 378.. in switch:game run forceload remove 10084 10000 10093 10122
execute if score #rg_pitchout_halloween switch.data matches 378.. in minecraft:overworld run forceload remove 10094 10000 10102 10122
execute if score #rg_pitchout_halloween switch.data matches 378.. in switch:game run forceload remove 10094 10000 10102 10122
execute if score #rg_pitchout_halloween switch.data matches 378.. in minecraft:overworld run forceload remove 10103 10000 10112 10122
execute if score #rg_pitchout_halloween switch.data matches 378.. in switch:game run forceload remove 10103 10000 10112 10122
execute if score #rg_pitchout_halloween switch.data matches 378.. in minecraft:overworld run forceload remove 10113 10000 10122 10122
execute if score #rg_pitchout_halloween switch.data matches 378.. in switch:game run forceload remove 10113 10000 10122 10122

execute if score #rg_pitchout_halloween switch.data matches 378.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Pitchout Halloween","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"18","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_pitchout_halloween switch.data matches 378.. run function switch:engine/log_message/apply {message:"Map `Pitchout Halloween` just regenerated!"}

execute if score #rg_pitchout_halloween switch.data matches 378.. run scoreboard players reset #rg_pitchout_halloween switch.data
execute if score #rg_pitchout_halloween switch.data matches 1.. run schedule function switch:maps/survival/pitchout_halloween/regenerate 1t

