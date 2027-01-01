
#> switch:maps/survival/jn_nature_box/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/jn_nature_box/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_jn_nature_box switch.data 1
execute if score #rg_jn_nature_box switch.data matches 1 run data modify storage switch:maps to_regenerate.jn_nature_box set value 2b
execute if score #rg_jn_nature_box switch.data matches 1 in minecraft:overworld run forceload add 0 10000 9 10134
execute if score #rg_jn_nature_box switch.data matches 1 in switch:game run forceload add 0 10000 9 10134
execute if score #rg_jn_nature_box switch.data matches 1 in minecraft:overworld run forceload add 10 10000 18 10134
execute if score #rg_jn_nature_box switch.data matches 1 in switch:game run forceload add 10 10000 18 10134
execute if score #rg_jn_nature_box switch.data matches 1 in minecraft:overworld run forceload add 19 10000 28 10134
execute if score #rg_jn_nature_box switch.data matches 1 in switch:game run forceload add 19 10000 28 10134
execute if score #rg_jn_nature_box switch.data matches 1 in minecraft:overworld run forceload add 29 10000 37 10134
execute if score #rg_jn_nature_box switch.data matches 1 in switch:game run forceload add 29 10000 37 10134
execute if score #rg_jn_nature_box switch.data matches 1 in minecraft:overworld run forceload add 38 10000 47 10134
execute if score #rg_jn_nature_box switch.data matches 1 in switch:game run forceload add 38 10000 47 10134
execute if score #rg_jn_nature_box switch.data matches 1 in minecraft:overworld run forceload add 48 10000 57 10134
execute if score #rg_jn_nature_box switch.data matches 1 in switch:game run forceload add 48 10000 57 10134
execute if score #rg_jn_nature_box switch.data matches 1 in minecraft:overworld run forceload add 58 10000 66 10134
execute if score #rg_jn_nature_box switch.data matches 1 in switch:game run forceload add 58 10000 66 10134
execute if score #rg_jn_nature_box switch.data matches 1 in minecraft:overworld run forceload add 67 10000 76 10134
execute if score #rg_jn_nature_box switch.data matches 1 in switch:game run forceload add 67 10000 76 10134
execute if score #rg_jn_nature_box switch.data matches 1 in minecraft:overworld run forceload add 77 10000 85 10134
execute if score #rg_jn_nature_box switch.data matches 1 in switch:game run forceload add 77 10000 85 10134
execute if score #rg_jn_nature_box switch.data matches 1 in minecraft:overworld run forceload add 86 10000 95 10134
execute if score #rg_jn_nature_box switch.data matches 1 in switch:game run forceload add 86 10000 95 10134
execute if score #rg_jn_nature_box switch.data matches 1 in minecraft:overworld run forceload add 96 10000 105 10134
execute if score #rg_jn_nature_box switch.data matches 1 in switch:game run forceload add 96 10000 105 10134
execute if score #rg_jn_nature_box switch.data matches 1 in minecraft:overworld run forceload add 106 10000 114 10134
execute if score #rg_jn_nature_box switch.data matches 1 in switch:game run forceload add 106 10000 114 10134
execute if score #rg_jn_nature_box switch.data matches 1 in minecraft:overworld run forceload add 115 10000 124 10134
execute if score #rg_jn_nature_box switch.data matches 1 in switch:game run forceload add 115 10000 124 10134
execute if score #rg_jn_nature_box switch.data matches 1 in minecraft:overworld run forceload add 125 10000 133 10134
execute if score #rg_jn_nature_box switch.data matches 1 in switch:game run forceload add 125 10000 133 10134
execute if score #rg_jn_nature_box switch.data matches 1 in minecraft:overworld run forceload add 134 10000 143 10134
execute if score #rg_jn_nature_box switch.data matches 1 in switch:game run forceload add 134 10000 143 10134
execute if score #rg_jn_nature_box switch.data matches 1 in minecraft:overworld run forceload add 144 10000 153 10134
execute if score #rg_jn_nature_box switch.data matches 1 in switch:game run forceload add 144 10000 153 10134
execute if score #rg_jn_nature_box switch.data matches 1 in minecraft:overworld run forceload add 154 10000 162 10134
execute if score #rg_jn_nature_box switch.data matches 1 in switch:game run forceload add 154 10000 162 10134
execute if score #rg_jn_nature_box switch.data matches 1 in minecraft:overworld run forceload add 163 10000 172 10134
execute if score #rg_jn_nature_box switch.data matches 1 in switch:game run forceload add 163 10000 172 10134
execute if score #rg_jn_nature_box switch.data matches 1 in minecraft:overworld run forceload add 173 10000 181 10134
execute if score #rg_jn_nature_box switch.data matches 1 in switch:game run forceload add 173 10000 181 10134
execute if score #rg_jn_nature_box switch.data matches 1 in minecraft:overworld run forceload add 182 10000 192 10134
execute if score #rg_jn_nature_box switch.data matches 1 in switch:game run forceload add 182 10000 192 10134

execute if score #rg_jn_nature_box switch.data matches 1 run scoreboard players set #rg_jn_nature_box_y switch.data 100
execute if score #rg_jn_nature_box switch.data matches 1 run scoreboard players set #rg_jn_nature_box_mod switch.data 0
execute if score #rg_jn_nature_box switch.data matches ..1620 summon marker run function switch:maps/survival/jn_nature_box/regeneration_on_marker

execute if score #rg_jn_nature_box switch.data matches 1621.. in switch:game run kill @e[type=item,x=96,y=100,z=10067,distance=..1000]
execute if score #rg_jn_nature_box switch.data matches 1621.. run data remove storage switch:maps to_regenerate.jn_nature_box

execute if score #rg_jn_nature_box switch.data matches 1621.. in minecraft:overworld run forceload remove 0 10000 9 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in switch:game run forceload remove 0 10000 9 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in minecraft:overworld run forceload remove 10 10000 18 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in switch:game run forceload remove 10 10000 18 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in minecraft:overworld run forceload remove 19 10000 28 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in switch:game run forceload remove 19 10000 28 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in minecraft:overworld run forceload remove 29 10000 37 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in switch:game run forceload remove 29 10000 37 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in minecraft:overworld run forceload remove 38 10000 47 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in switch:game run forceload remove 38 10000 47 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in minecraft:overworld run forceload remove 48 10000 57 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in switch:game run forceload remove 48 10000 57 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in minecraft:overworld run forceload remove 58 10000 66 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in switch:game run forceload remove 58 10000 66 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in minecraft:overworld run forceload remove 67 10000 76 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in switch:game run forceload remove 67 10000 76 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in minecraft:overworld run forceload remove 77 10000 85 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in switch:game run forceload remove 77 10000 85 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in minecraft:overworld run forceload remove 86 10000 95 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in switch:game run forceload remove 86 10000 95 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in minecraft:overworld run forceload remove 96 10000 105 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in switch:game run forceload remove 96 10000 105 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in minecraft:overworld run forceload remove 106 10000 114 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in switch:game run forceload remove 106 10000 114 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in minecraft:overworld run forceload remove 115 10000 124 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in switch:game run forceload remove 115 10000 124 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in minecraft:overworld run forceload remove 125 10000 133 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in switch:game run forceload remove 125 10000 133 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in minecraft:overworld run forceload remove 134 10000 143 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in switch:game run forceload remove 134 10000 143 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in minecraft:overworld run forceload remove 144 10000 153 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in switch:game run forceload remove 144 10000 153 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in minecraft:overworld run forceload remove 154 10000 162 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in switch:game run forceload remove 154 10000 162 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in minecraft:overworld run forceload remove 163 10000 172 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in switch:game run forceload remove 163 10000 172 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in minecraft:overworld run forceload remove 173 10000 181 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in switch:game run forceload remove 173 10000 181 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in minecraft:overworld run forceload remove 182 10000 192 10134
execute if score #rg_jn_nature_box switch.data matches 1621.. in switch:game run forceload remove 182 10000 192 10134

execute if score #rg_jn_nature_box switch.data matches 1621.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Nature Box","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"1","color":"#FFA600"},{"text":"m","color":"#FFE60A"},{"text":"21","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_jn_nature_box switch.data matches 1621.. run function switch:engine/log_message/apply {message:"Map `Nature Box` just regenerated!"}

execute if score #rg_jn_nature_box switch.data matches 1621.. run scoreboard players reset #rg_jn_nature_box switch.data
execute if score #rg_jn_nature_box switch.data matches 1.. run schedule function switch:maps/survival/jn_nature_box/regenerate 1t

