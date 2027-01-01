
#> switch:maps/survival/minigolf/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/minigolf/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_minigolf switch.data 1
execute if score #rg_minigolf switch.data matches 1 run data modify storage switch:maps to_regenerate.minigolf set value 2b
execute if score #rg_minigolf switch.data matches 1 in minecraft:overworld run forceload add 10000 8000 10008 8140
execute if score #rg_minigolf switch.data matches 1 in switch:game run forceload add 10000 8000 10008 8140
execute if score #rg_minigolf switch.data matches 1 in minecraft:overworld run forceload add 10009 8000 10017 8140
execute if score #rg_minigolf switch.data matches 1 in switch:game run forceload add 10009 8000 10017 8140
execute if score #rg_minigolf switch.data matches 1 in minecraft:overworld run forceload add 10018 8000 10027 8140
execute if score #rg_minigolf switch.data matches 1 in switch:game run forceload add 10018 8000 10027 8140
execute if score #rg_minigolf switch.data matches 1 in minecraft:overworld run forceload add 10028 8000 10036 8140
execute if score #rg_minigolf switch.data matches 1 in switch:game run forceload add 10028 8000 10036 8140
execute if score #rg_minigolf switch.data matches 1 in minecraft:overworld run forceload add 10037 8000 10045 8140
execute if score #rg_minigolf switch.data matches 1 in switch:game run forceload add 10037 8000 10045 8140
execute if score #rg_minigolf switch.data matches 1 in minecraft:overworld run forceload add 10046 8000 10054 8140
execute if score #rg_minigolf switch.data matches 1 in switch:game run forceload add 10046 8000 10054 8140
execute if score #rg_minigolf switch.data matches 1 in minecraft:overworld run forceload add 10055 8000 10064 8140
execute if score #rg_minigolf switch.data matches 1 in switch:game run forceload add 10055 8000 10064 8140
execute if score #rg_minigolf switch.data matches 1 in minecraft:overworld run forceload add 10065 8000 10073 8140
execute if score #rg_minigolf switch.data matches 1 in switch:game run forceload add 10065 8000 10073 8140
execute if score #rg_minigolf switch.data matches 1 in minecraft:overworld run forceload add 10074 8000 10082 8140
execute if score #rg_minigolf switch.data matches 1 in switch:game run forceload add 10074 8000 10082 8140
execute if score #rg_minigolf switch.data matches 1 in minecraft:overworld run forceload add 10083 8000 10091 8140
execute if score #rg_minigolf switch.data matches 1 in switch:game run forceload add 10083 8000 10091 8140
execute if score #rg_minigolf switch.data matches 1 in minecraft:overworld run forceload add 10092 8000 10100 8140
execute if score #rg_minigolf switch.data matches 1 in switch:game run forceload add 10092 8000 10100 8140
execute if score #rg_minigolf switch.data matches 1 in minecraft:overworld run forceload add 10101 8000 10110 8140
execute if score #rg_minigolf switch.data matches 1 in switch:game run forceload add 10101 8000 10110 8140
execute if score #rg_minigolf switch.data matches 1 in minecraft:overworld run forceload add 10111 8000 10119 8140
execute if score #rg_minigolf switch.data matches 1 in switch:game run forceload add 10111 8000 10119 8140
execute if score #rg_minigolf switch.data matches 1 in minecraft:overworld run forceload add 10120 8000 10128 8140
execute if score #rg_minigolf switch.data matches 1 in switch:game run forceload add 10120 8000 10128 8140
execute if score #rg_minigolf switch.data matches 1 in minecraft:overworld run forceload add 10129 8000 10137 8140
execute if score #rg_minigolf switch.data matches 1 in switch:game run forceload add 10129 8000 10137 8140
execute if score #rg_minigolf switch.data matches 1 in minecraft:overworld run forceload add 10138 8000 10147 8140
execute if score #rg_minigolf switch.data matches 1 in switch:game run forceload add 10138 8000 10147 8140
execute if score #rg_minigolf switch.data matches 1 in minecraft:overworld run forceload add 10148 8000 10156 8140
execute if score #rg_minigolf switch.data matches 1 in switch:game run forceload add 10148 8000 10156 8140
execute if score #rg_minigolf switch.data matches 1 in minecraft:overworld run forceload add 10157 8000 10166 8140
execute if score #rg_minigolf switch.data matches 1 in switch:game run forceload add 10157 8000 10166 8140

execute if score #rg_minigolf switch.data matches 1 run scoreboard players set #rg_minigolf_y switch.data 84
execute if score #rg_minigolf switch.data matches 1 run scoreboard players set #rg_minigolf_mod switch.data 0
execute if score #rg_minigolf switch.data matches ..954 summon marker run function switch:maps/survival/minigolf/regeneration_on_marker

execute if score #rg_minigolf switch.data matches 955.. in switch:game run kill @e[type=item,x=10083,y=84,z=8070,distance=..1000]
execute if score #rg_minigolf switch.data matches 955.. run data remove storage switch:maps to_regenerate.minigolf

execute if score #rg_minigolf switch.data matches 955.. in minecraft:overworld run forceload remove 10000 8000 10008 8140
execute if score #rg_minigolf switch.data matches 955.. in switch:game run forceload remove 10000 8000 10008 8140
execute if score #rg_minigolf switch.data matches 955.. in minecraft:overworld run forceload remove 10009 8000 10017 8140
execute if score #rg_minigolf switch.data matches 955.. in switch:game run forceload remove 10009 8000 10017 8140
execute if score #rg_minigolf switch.data matches 955.. in minecraft:overworld run forceload remove 10018 8000 10027 8140
execute if score #rg_minigolf switch.data matches 955.. in switch:game run forceload remove 10018 8000 10027 8140
execute if score #rg_minigolf switch.data matches 955.. in minecraft:overworld run forceload remove 10028 8000 10036 8140
execute if score #rg_minigolf switch.data matches 955.. in switch:game run forceload remove 10028 8000 10036 8140
execute if score #rg_minigolf switch.data matches 955.. in minecraft:overworld run forceload remove 10037 8000 10045 8140
execute if score #rg_minigolf switch.data matches 955.. in switch:game run forceload remove 10037 8000 10045 8140
execute if score #rg_minigolf switch.data matches 955.. in minecraft:overworld run forceload remove 10046 8000 10054 8140
execute if score #rg_minigolf switch.data matches 955.. in switch:game run forceload remove 10046 8000 10054 8140
execute if score #rg_minigolf switch.data matches 955.. in minecraft:overworld run forceload remove 10055 8000 10064 8140
execute if score #rg_minigolf switch.data matches 955.. in switch:game run forceload remove 10055 8000 10064 8140
execute if score #rg_minigolf switch.data matches 955.. in minecraft:overworld run forceload remove 10065 8000 10073 8140
execute if score #rg_minigolf switch.data matches 955.. in switch:game run forceload remove 10065 8000 10073 8140
execute if score #rg_minigolf switch.data matches 955.. in minecraft:overworld run forceload remove 10074 8000 10082 8140
execute if score #rg_minigolf switch.data matches 955.. in switch:game run forceload remove 10074 8000 10082 8140
execute if score #rg_minigolf switch.data matches 955.. in minecraft:overworld run forceload remove 10083 8000 10091 8140
execute if score #rg_minigolf switch.data matches 955.. in switch:game run forceload remove 10083 8000 10091 8140
execute if score #rg_minigolf switch.data matches 955.. in minecraft:overworld run forceload remove 10092 8000 10100 8140
execute if score #rg_minigolf switch.data matches 955.. in switch:game run forceload remove 10092 8000 10100 8140
execute if score #rg_minigolf switch.data matches 955.. in minecraft:overworld run forceload remove 10101 8000 10110 8140
execute if score #rg_minigolf switch.data matches 955.. in switch:game run forceload remove 10101 8000 10110 8140
execute if score #rg_minigolf switch.data matches 955.. in minecraft:overworld run forceload remove 10111 8000 10119 8140
execute if score #rg_minigolf switch.data matches 955.. in switch:game run forceload remove 10111 8000 10119 8140
execute if score #rg_minigolf switch.data matches 955.. in minecraft:overworld run forceload remove 10120 8000 10128 8140
execute if score #rg_minigolf switch.data matches 955.. in switch:game run forceload remove 10120 8000 10128 8140
execute if score #rg_minigolf switch.data matches 955.. in minecraft:overworld run forceload remove 10129 8000 10137 8140
execute if score #rg_minigolf switch.data matches 955.. in switch:game run forceload remove 10129 8000 10137 8140
execute if score #rg_minigolf switch.data matches 955.. in minecraft:overworld run forceload remove 10138 8000 10147 8140
execute if score #rg_minigolf switch.data matches 955.. in switch:game run forceload remove 10138 8000 10147 8140
execute if score #rg_minigolf switch.data matches 955.. in minecraft:overworld run forceload remove 10148 8000 10156 8140
execute if score #rg_minigolf switch.data matches 955.. in switch:game run forceload remove 10148 8000 10156 8140
execute if score #rg_minigolf switch.data matches 955.. in minecraft:overworld run forceload remove 10157 8000 10166 8140
execute if score #rg_minigolf switch.data matches 955.. in switch:game run forceload remove 10157 8000 10166 8140

execute if score #rg_minigolf switch.data matches 955.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Minigolf","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"47","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_minigolf switch.data matches 955.. run function switch:engine/log_message/apply {message:"Map `Minigolf` just regenerated!"}

execute if score #rg_minigolf switch.data matches 955.. run scoreboard players reset #rg_minigolf switch.data
execute if score #rg_minigolf switch.data matches 1.. run schedule function switch:maps/survival/minigolf/regenerate 1t

