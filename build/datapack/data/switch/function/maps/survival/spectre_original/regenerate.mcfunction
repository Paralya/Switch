
#> switch:maps/survival/spectre_original/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/spectre_original/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_spectre_original switch.data 1
execute if score #rg_spectre_original switch.data matches 1 run data modify storage switch:maps to_regenerate.spectre_original set value 2b
execute if score #rg_spectre_original switch.data matches 1 in minecraft:overworld run forceload add -2000 2000 -1991 2095
execute if score #rg_spectre_original switch.data matches 1 in switch:game run forceload add -2000 2000 -1991 2095
execute if score #rg_spectre_original switch.data matches 1 in minecraft:overworld run forceload add -1990 2000 -1982 2095
execute if score #rg_spectre_original switch.data matches 1 in switch:game run forceload add -1990 2000 -1982 2095
execute if score #rg_spectre_original switch.data matches 1 in minecraft:overworld run forceload add -1981 2000 -1972 2095
execute if score #rg_spectre_original switch.data matches 1 in switch:game run forceload add -1981 2000 -1972 2095
execute if score #rg_spectre_original switch.data matches 1 in minecraft:overworld run forceload add -1971 2000 -1963 2095
execute if score #rg_spectre_original switch.data matches 1 in switch:game run forceload add -1971 2000 -1963 2095
execute if score #rg_spectre_original switch.data matches 1 in minecraft:overworld run forceload add -1962 2000 -1953 2095
execute if score #rg_spectre_original switch.data matches 1 in switch:game run forceload add -1962 2000 -1953 2095
execute if score #rg_spectre_original switch.data matches 1 in minecraft:overworld run forceload add -1952 2000 -1944 2095
execute if score #rg_spectre_original switch.data matches 1 in switch:game run forceload add -1952 2000 -1944 2095
execute if score #rg_spectre_original switch.data matches 1 in minecraft:overworld run forceload add -1943 2000 -1934 2095
execute if score #rg_spectre_original switch.data matches 1 in switch:game run forceload add -1943 2000 -1934 2095
execute if score #rg_spectre_original switch.data matches 1 in minecraft:overworld run forceload add -1933 2000 -1925 2095
execute if score #rg_spectre_original switch.data matches 1 in switch:game run forceload add -1933 2000 -1925 2095
execute if score #rg_spectre_original switch.data matches 1 in minecraft:overworld run forceload add -1924 2000 -1914 2095
execute if score #rg_spectre_original switch.data matches 1 in switch:game run forceload add -1924 2000 -1914 2095

execute if score #rg_spectre_original switch.data matches 1 run scoreboard players set #rg_spectre_original_y switch.data 100
execute if score #rg_spectre_original switch.data matches 1 run scoreboard players set #rg_spectre_original_mod switch.data 0
execute if score #rg_spectre_original switch.data matches ..774 summon marker run function switch:maps/survival/spectre_original/regeneration_on_marker

execute if score #rg_spectre_original switch.data matches 775.. in switch:game run kill @e[type=item,x=-1957,y=100,z=2047,distance=..1000]
execute if score #rg_spectre_original switch.data matches 775.. run data remove storage switch:maps to_regenerate.spectre_original

execute if score #rg_spectre_original switch.data matches 775.. in minecraft:overworld run forceload remove -2000 2000 -1991 2095
execute if score #rg_spectre_original switch.data matches 775.. in switch:game run forceload remove -2000 2000 -1991 2095
execute if score #rg_spectre_original switch.data matches 775.. in minecraft:overworld run forceload remove -1990 2000 -1982 2095
execute if score #rg_spectre_original switch.data matches 775.. in switch:game run forceload remove -1990 2000 -1982 2095
execute if score #rg_spectre_original switch.data matches 775.. in minecraft:overworld run forceload remove -1981 2000 -1972 2095
execute if score #rg_spectre_original switch.data matches 775.. in switch:game run forceload remove -1981 2000 -1972 2095
execute if score #rg_spectre_original switch.data matches 775.. in minecraft:overworld run forceload remove -1971 2000 -1963 2095
execute if score #rg_spectre_original switch.data matches 775.. in switch:game run forceload remove -1971 2000 -1963 2095
execute if score #rg_spectre_original switch.data matches 775.. in minecraft:overworld run forceload remove -1962 2000 -1953 2095
execute if score #rg_spectre_original switch.data matches 775.. in switch:game run forceload remove -1962 2000 -1953 2095
execute if score #rg_spectre_original switch.data matches 775.. in minecraft:overworld run forceload remove -1952 2000 -1944 2095
execute if score #rg_spectre_original switch.data matches 775.. in switch:game run forceload remove -1952 2000 -1944 2095
execute if score #rg_spectre_original switch.data matches 775.. in minecraft:overworld run forceload remove -1943 2000 -1934 2095
execute if score #rg_spectre_original switch.data matches 775.. in switch:game run forceload remove -1943 2000 -1934 2095
execute if score #rg_spectre_original switch.data matches 775.. in minecraft:overworld run forceload remove -1933 2000 -1925 2095
execute if score #rg_spectre_original switch.data matches 775.. in switch:game run forceload remove -1933 2000 -1925 2095
execute if score #rg_spectre_original switch.data matches 775.. in minecraft:overworld run forceload remove -1924 2000 -1914 2095
execute if score #rg_spectre_original switch.data matches 775.. in switch:game run forceload remove -1924 2000 -1914 2095

execute if score #rg_spectre_original switch.data matches 775.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Spectre Original","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"38","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_spectre_original switch.data matches 775.. run function switch:engine/log_message/apply {message:"Map `Spectre Original` just regenerated!"}

execute if score #rg_spectre_original switch.data matches 775.. run scoreboard players reset #rg_spectre_original switch.data
execute if score #rg_spectre_original switch.data matches 1.. run schedule function switch:maps/survival/spectre_original/regenerate 1t

