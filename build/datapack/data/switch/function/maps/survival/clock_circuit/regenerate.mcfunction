
#> switch:maps/survival/clock_circuit/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/clock_circuit/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_clock_circuit switch.data 1
execute if score #rg_clock_circuit switch.data matches 1 run data modify storage switch:maps to_regenerate.clock_circuit set value 2b
execute if score #rg_clock_circuit switch.data matches 1 in minecraft:overworld run forceload add 6032 -5087 6039 -4931
execute if score #rg_clock_circuit switch.data matches 1 in switch:game run forceload add 6032 -5087 6039 -4931
execute if score #rg_clock_circuit switch.data matches 1 in minecraft:overworld run forceload add 6040 -5087 6048 -4931
execute if score #rg_clock_circuit switch.data matches 1 in switch:game run forceload add 6040 -5087 6048 -4931
execute if score #rg_clock_circuit switch.data matches 1 in minecraft:overworld run forceload add 6049 -5087 6056 -4931
execute if score #rg_clock_circuit switch.data matches 1 in switch:game run forceload add 6049 -5087 6056 -4931
execute if score #rg_clock_circuit switch.data matches 1 in minecraft:overworld run forceload add 6057 -5087 6065 -4931
execute if score #rg_clock_circuit switch.data matches 1 in switch:game run forceload add 6057 -5087 6065 -4931
execute if score #rg_clock_circuit switch.data matches 1 in minecraft:overworld run forceload add 6066 -5087 6073 -4931
execute if score #rg_clock_circuit switch.data matches 1 in switch:game run forceload add 6066 -5087 6073 -4931
execute if score #rg_clock_circuit switch.data matches 1 in minecraft:overworld run forceload add 6074 -5087 6082 -4931
execute if score #rg_clock_circuit switch.data matches 1 in switch:game run forceload add 6074 -5087 6082 -4931
execute if score #rg_clock_circuit switch.data matches 1 in minecraft:overworld run forceload add 6083 -5087 6090 -4931
execute if score #rg_clock_circuit switch.data matches 1 in switch:game run forceload add 6083 -5087 6090 -4931
execute if score #rg_clock_circuit switch.data matches 1 in minecraft:overworld run forceload add 6091 -5087 6098 -4931
execute if score #rg_clock_circuit switch.data matches 1 in switch:game run forceload add 6091 -5087 6098 -4931
execute if score #rg_clock_circuit switch.data matches 1 in minecraft:overworld run forceload add 6099 -5087 6107 -4931
execute if score #rg_clock_circuit switch.data matches 1 in switch:game run forceload add 6099 -5087 6107 -4931
execute if score #rg_clock_circuit switch.data matches 1 in minecraft:overworld run forceload add 6108 -5087 6115 -4931
execute if score #rg_clock_circuit switch.data matches 1 in switch:game run forceload add 6108 -5087 6115 -4931
execute if score #rg_clock_circuit switch.data matches 1 in minecraft:overworld run forceload add 6116 -5087 6124 -4931
execute if score #rg_clock_circuit switch.data matches 1 in switch:game run forceload add 6116 -5087 6124 -4931
execute if score #rg_clock_circuit switch.data matches 1 in minecraft:overworld run forceload add 6125 -5087 6132 -4931
execute if score #rg_clock_circuit switch.data matches 1 in switch:game run forceload add 6125 -5087 6132 -4931
execute if score #rg_clock_circuit switch.data matches 1 in minecraft:overworld run forceload add 6133 -5087 6140 -4931
execute if score #rg_clock_circuit switch.data matches 1 in switch:game run forceload add 6133 -5087 6140 -4931
execute if score #rg_clock_circuit switch.data matches 1 in minecraft:overworld run forceload add 6141 -5087 6149 -4931
execute if score #rg_clock_circuit switch.data matches 1 in switch:game run forceload add 6141 -5087 6149 -4931
execute if score #rg_clock_circuit switch.data matches 1 in minecraft:overworld run forceload add 6150 -5087 6157 -4931
execute if score #rg_clock_circuit switch.data matches 1 in switch:game run forceload add 6150 -5087 6157 -4931
execute if score #rg_clock_circuit switch.data matches 1 in minecraft:overworld run forceload add 6158 -5087 6166 -4931
execute if score #rg_clock_circuit switch.data matches 1 in switch:game run forceload add 6158 -5087 6166 -4931
execute if score #rg_clock_circuit switch.data matches 1 in minecraft:overworld run forceload add 6167 -5087 6174 -4931
execute if score #rg_clock_circuit switch.data matches 1 in switch:game run forceload add 6167 -5087 6174 -4931
execute if score #rg_clock_circuit switch.data matches 1 in minecraft:overworld run forceload add 6175 -5087 6183 -4931
execute if score #rg_clock_circuit switch.data matches 1 in switch:game run forceload add 6175 -5087 6183 -4931
execute if score #rg_clock_circuit switch.data matches 1 in minecraft:overworld run forceload add 6184 -5087 6192 -4931
execute if score #rg_clock_circuit switch.data matches 1 in switch:game run forceload add 6184 -5087 6192 -4931

execute if score #rg_clock_circuit switch.data matches 1 run scoreboard players set #rg_clock_circuit_y switch.data 70
execute if score #rg_clock_circuit switch.data matches 1 run scoreboard players set #rg_clock_circuit_mod switch.data 0
execute if score #rg_clock_circuit switch.data matches ..1957 summon marker run function switch:maps/survival/clock_circuit/regeneration_on_marker

execute if score #rg_clock_circuit switch.data matches 1958.. in switch:game run kill @e[type=item,x=6112,y=70,z=-5009,distance=..1000]
execute if score #rg_clock_circuit switch.data matches 1958.. run data remove storage switch:maps to_regenerate.clock_circuit

execute if score #rg_clock_circuit switch.data matches 1958.. in minecraft:overworld run forceload remove 6032 -5087 6039 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in switch:game run forceload remove 6032 -5087 6039 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in minecraft:overworld run forceload remove 6040 -5087 6048 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in switch:game run forceload remove 6040 -5087 6048 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in minecraft:overworld run forceload remove 6049 -5087 6056 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in switch:game run forceload remove 6049 -5087 6056 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in minecraft:overworld run forceload remove 6057 -5087 6065 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in switch:game run forceload remove 6057 -5087 6065 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in minecraft:overworld run forceload remove 6066 -5087 6073 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in switch:game run forceload remove 6066 -5087 6073 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in minecraft:overworld run forceload remove 6074 -5087 6082 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in switch:game run forceload remove 6074 -5087 6082 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in minecraft:overworld run forceload remove 6083 -5087 6090 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in switch:game run forceload remove 6083 -5087 6090 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in minecraft:overworld run forceload remove 6091 -5087 6098 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in switch:game run forceload remove 6091 -5087 6098 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in minecraft:overworld run forceload remove 6099 -5087 6107 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in switch:game run forceload remove 6099 -5087 6107 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in minecraft:overworld run forceload remove 6108 -5087 6115 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in switch:game run forceload remove 6108 -5087 6115 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in minecraft:overworld run forceload remove 6116 -5087 6124 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in switch:game run forceload remove 6116 -5087 6124 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in minecraft:overworld run forceload remove 6125 -5087 6132 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in switch:game run forceload remove 6125 -5087 6132 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in minecraft:overworld run forceload remove 6133 -5087 6140 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in switch:game run forceload remove 6133 -5087 6140 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in minecraft:overworld run forceload remove 6141 -5087 6149 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in switch:game run forceload remove 6141 -5087 6149 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in minecraft:overworld run forceload remove 6150 -5087 6157 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in switch:game run forceload remove 6150 -5087 6157 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in minecraft:overworld run forceload remove 6158 -5087 6166 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in switch:game run forceload remove 6158 -5087 6166 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in minecraft:overworld run forceload remove 6167 -5087 6174 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in switch:game run forceload remove 6167 -5087 6174 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in minecraft:overworld run forceload remove 6175 -5087 6183 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in switch:game run forceload remove 6175 -5087 6183 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in minecraft:overworld run forceload remove 6184 -5087 6192 -4931
execute if score #rg_clock_circuit switch.data matches 1958.. in switch:game run forceload remove 6184 -5087 6192 -4931

execute if score #rg_clock_circuit switch.data matches 1958.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Clock Circuit","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"1","color":"#FFA600"},{"text":"m","color":"#FFE60A"},{"text":"37","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_clock_circuit switch.data matches 1958.. run function switch:engine/log_message/apply {message:"Map `Clock Circuit` just regenerated!"}

execute if score #rg_clock_circuit switch.data matches 1958.. run scoreboard players reset #rg_clock_circuit switch.data
execute if score #rg_clock_circuit switch.data matches 1.. run schedule function switch:maps/survival/clock_circuit/regenerate 1t

