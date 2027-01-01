
#> switch:maps/survival/ctf_forest_castles/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/ctf_forest_castles/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_ctf_forest_castles switch.data 1
execute if score #rg_ctf_forest_castles switch.data matches 1 run data modify storage switch:maps to_regenerate.ctf_forest_castles set value 2b
execute if score #rg_ctf_forest_castles switch.data matches 1 in minecraft:overworld run forceload add -12000 -12000 -11995 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in switch:game run forceload add -12000 -12000 -11995 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in minecraft:overworld run forceload add -11994 -12000 -11989 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in switch:game run forceload add -11994 -12000 -11989 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in minecraft:overworld run forceload add -11988 -12000 -11983 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in switch:game run forceload add -11988 -12000 -11983 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in minecraft:overworld run forceload add -11982 -12000 -11977 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in switch:game run forceload add -11982 -12000 -11977 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in minecraft:overworld run forceload add -11976 -12000 -11971 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in switch:game run forceload add -11976 -12000 -11971 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in minecraft:overworld run forceload add -11970 -12000 -11965 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in switch:game run forceload add -11970 -12000 -11965 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in minecraft:overworld run forceload add -11964 -12000 -11959 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in switch:game run forceload add -11964 -12000 -11959 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in minecraft:overworld run forceload add -11958 -12000 -11953 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in switch:game run forceload add -11958 -12000 -11953 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in minecraft:overworld run forceload add -11952 -12000 -11948 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in switch:game run forceload add -11952 -12000 -11948 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in minecraft:overworld run forceload add -11947 -12000 -11942 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in switch:game run forceload add -11947 -12000 -11942 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in minecraft:overworld run forceload add -11941 -12000 -11936 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in switch:game run forceload add -11941 -12000 -11936 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in minecraft:overworld run forceload add -11935 -12000 -11930 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in switch:game run forceload add -11935 -12000 -11930 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in minecraft:overworld run forceload add -11929 -12000 -11924 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in switch:game run forceload add -11929 -12000 -11924 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in minecraft:overworld run forceload add -11923 -12000 -11918 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in switch:game run forceload add -11923 -12000 -11918 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in minecraft:overworld run forceload add -11917 -12000 -11912 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in switch:game run forceload add -11917 -12000 -11912 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in minecraft:overworld run forceload add -11911 -12000 -11906 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in switch:game run forceload add -11911 -12000 -11906 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in minecraft:overworld run forceload add -11905 -12000 -11899 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1 in switch:game run forceload add -11905 -12000 -11899 -11784

execute if score #rg_ctf_forest_castles switch.data matches 1 run scoreboard players set #rg_ctf_forest_castles_y switch.data 100
execute if score #rg_ctf_forest_castles switch.data matches 1 run scoreboard players set #rg_ctf_forest_castles_mod switch.data 0
execute if score #rg_ctf_forest_castles switch.data matches ..1105 summon marker run function switch:maps/survival/ctf_forest_castles/regeneration_on_marker

execute if score #rg_ctf_forest_castles switch.data matches 1106.. in switch:game run kill @e[type=item,x=-11949,y=100,z=-11892,distance=..1000]
execute if score #rg_ctf_forest_castles switch.data matches 1106.. run data remove storage switch:maps to_regenerate.ctf_forest_castles

execute if score #rg_ctf_forest_castles switch.data matches 1106.. in minecraft:overworld run forceload remove -12000 -12000 -11995 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in switch:game run forceload remove -12000 -12000 -11995 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in minecraft:overworld run forceload remove -11994 -12000 -11989 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in switch:game run forceload remove -11994 -12000 -11989 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in minecraft:overworld run forceload remove -11988 -12000 -11983 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in switch:game run forceload remove -11988 -12000 -11983 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in minecraft:overworld run forceload remove -11982 -12000 -11977 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in switch:game run forceload remove -11982 -12000 -11977 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in minecraft:overworld run forceload remove -11976 -12000 -11971 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in switch:game run forceload remove -11976 -12000 -11971 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in minecraft:overworld run forceload remove -11970 -12000 -11965 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in switch:game run forceload remove -11970 -12000 -11965 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in minecraft:overworld run forceload remove -11964 -12000 -11959 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in switch:game run forceload remove -11964 -12000 -11959 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in minecraft:overworld run forceload remove -11958 -12000 -11953 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in switch:game run forceload remove -11958 -12000 -11953 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in minecraft:overworld run forceload remove -11952 -12000 -11948 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in switch:game run forceload remove -11952 -12000 -11948 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in minecraft:overworld run forceload remove -11947 -12000 -11942 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in switch:game run forceload remove -11947 -12000 -11942 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in minecraft:overworld run forceload remove -11941 -12000 -11936 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in switch:game run forceload remove -11941 -12000 -11936 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in minecraft:overworld run forceload remove -11935 -12000 -11930 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in switch:game run forceload remove -11935 -12000 -11930 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in minecraft:overworld run forceload remove -11929 -12000 -11924 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in switch:game run forceload remove -11929 -12000 -11924 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in minecraft:overworld run forceload remove -11923 -12000 -11918 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in switch:game run forceload remove -11923 -12000 -11918 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in minecraft:overworld run forceload remove -11917 -12000 -11912 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in switch:game run forceload remove -11917 -12000 -11912 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in minecraft:overworld run forceload remove -11911 -12000 -11906 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in switch:game run forceload remove -11911 -12000 -11906 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in minecraft:overworld run forceload remove -11905 -12000 -11899 -11784
execute if score #rg_ctf_forest_castles switch.data matches 1106.. in switch:game run forceload remove -11905 -12000 -11899 -11784

execute if score #rg_ctf_forest_castles switch.data matches 1106.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Forest Castle","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"55","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_ctf_forest_castles switch.data matches 1106.. run function switch:engine/log_message/apply {message:"Map `Forest Castle` just regenerated!"}

execute if score #rg_ctf_forest_castles switch.data matches 1106.. run scoreboard players reset #rg_ctf_forest_castles switch.data
execute if score #rg_ctf_forest_castles switch.data matches 1.. run schedule function switch:maps/survival/ctf_forest_castles/regenerate 1t

