
#> switch:maps/survival/cathedrale_liege/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/cathedrale_liege/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_cathedrale_liege switch.data 1
execute if score #rg_cathedrale_liege switch.data matches 1 run data modify storage switch:maps to_regenerate.cathedrale_liege set value 2b
execute if score #rg_cathedrale_liege switch.data matches 1 in minecraft:overworld run forceload add -2000 -6000 -1988 -5916
execute if score #rg_cathedrale_liege switch.data matches 1 in switch:game run forceload add -2000 -6000 -1988 -5916
execute if score #rg_cathedrale_liege switch.data matches 1 in minecraft:overworld run forceload add -1987 -6000 -1976 -5916
execute if score #rg_cathedrale_liege switch.data matches 1 in switch:game run forceload add -1987 -6000 -1976 -5916
execute if score #rg_cathedrale_liege switch.data matches 1 in minecraft:overworld run forceload add -1975 -6000 -1963 -5916
execute if score #rg_cathedrale_liege switch.data matches 1 in switch:game run forceload add -1975 -6000 -1963 -5916
execute if score #rg_cathedrale_liege switch.data matches 1 in minecraft:overworld run forceload add -1962 -6000 -1951 -5916
execute if score #rg_cathedrale_liege switch.data matches 1 in switch:game run forceload add -1962 -6000 -1951 -5916
execute if score #rg_cathedrale_liege switch.data matches 1 in minecraft:overworld run forceload add -1950 -6000 -1938 -5916
execute if score #rg_cathedrale_liege switch.data matches 1 in switch:game run forceload add -1950 -6000 -1938 -5916
execute if score #rg_cathedrale_liege switch.data matches 1 in minecraft:overworld run forceload add -1937 -6000 -1926 -5916
execute if score #rg_cathedrale_liege switch.data matches 1 in switch:game run forceload add -1937 -6000 -1926 -5916
execute if score #rg_cathedrale_liege switch.data matches 1 in minecraft:overworld run forceload add -1925 -6000 -1913 -5916
execute if score #rg_cathedrale_liege switch.data matches 1 in switch:game run forceload add -1925 -6000 -1913 -5916
execute if score #rg_cathedrale_liege switch.data matches 1 in minecraft:overworld run forceload add -1912 -6000 -1901 -5916
execute if score #rg_cathedrale_liege switch.data matches 1 in switch:game run forceload add -1912 -6000 -1901 -5916
execute if score #rg_cathedrale_liege switch.data matches 1 in minecraft:overworld run forceload add -1900 -6000 -1888 -5916
execute if score #rg_cathedrale_liege switch.data matches 1 in switch:game run forceload add -1900 -6000 -1888 -5916
execute if score #rg_cathedrale_liege switch.data matches 1 in minecraft:overworld run forceload add -1887 -6000 -1876 -5916
execute if score #rg_cathedrale_liege switch.data matches 1 in switch:game run forceload add -1887 -6000 -1876 -5916
execute if score #rg_cathedrale_liege switch.data matches 1 in minecraft:overworld run forceload add -1875 -6000 -1862 -5916
execute if score #rg_cathedrale_liege switch.data matches 1 in switch:game run forceload add -1875 -6000 -1862 -5916

execute if score #rg_cathedrale_liege switch.data matches 1 run scoreboard players set #rg_cathedrale_liege_y switch.data 100
execute if score #rg_cathedrale_liege switch.data matches 1 run scoreboard players set #rg_cathedrale_liege_mod switch.data 0
execute if score #rg_cathedrale_liege switch.data matches ..1826 summon marker run function switch:maps/survival/cathedrale_liege/regeneration_on_marker

execute if score #rg_cathedrale_liege switch.data matches 1827.. in switch:game run kill @e[type=item,x=-1931,y=100,z=-5958,distance=..1000]
execute if score #rg_cathedrale_liege switch.data matches 1827.. run data remove storage switch:maps to_regenerate.cathedrale_liege

execute if score #rg_cathedrale_liege switch.data matches 1827.. in minecraft:overworld run forceload remove -2000 -6000 -1988 -5916
execute if score #rg_cathedrale_liege switch.data matches 1827.. in switch:game run forceload remove -2000 -6000 -1988 -5916
execute if score #rg_cathedrale_liege switch.data matches 1827.. in minecraft:overworld run forceload remove -1987 -6000 -1976 -5916
execute if score #rg_cathedrale_liege switch.data matches 1827.. in switch:game run forceload remove -1987 -6000 -1976 -5916
execute if score #rg_cathedrale_liege switch.data matches 1827.. in minecraft:overworld run forceload remove -1975 -6000 -1963 -5916
execute if score #rg_cathedrale_liege switch.data matches 1827.. in switch:game run forceload remove -1975 -6000 -1963 -5916
execute if score #rg_cathedrale_liege switch.data matches 1827.. in minecraft:overworld run forceload remove -1962 -6000 -1951 -5916
execute if score #rg_cathedrale_liege switch.data matches 1827.. in switch:game run forceload remove -1962 -6000 -1951 -5916
execute if score #rg_cathedrale_liege switch.data matches 1827.. in minecraft:overworld run forceload remove -1950 -6000 -1938 -5916
execute if score #rg_cathedrale_liege switch.data matches 1827.. in switch:game run forceload remove -1950 -6000 -1938 -5916
execute if score #rg_cathedrale_liege switch.data matches 1827.. in minecraft:overworld run forceload remove -1937 -6000 -1926 -5916
execute if score #rg_cathedrale_liege switch.data matches 1827.. in switch:game run forceload remove -1937 -6000 -1926 -5916
execute if score #rg_cathedrale_liege switch.data matches 1827.. in minecraft:overworld run forceload remove -1925 -6000 -1913 -5916
execute if score #rg_cathedrale_liege switch.data matches 1827.. in switch:game run forceload remove -1925 -6000 -1913 -5916
execute if score #rg_cathedrale_liege switch.data matches 1827.. in minecraft:overworld run forceload remove -1912 -6000 -1901 -5916
execute if score #rg_cathedrale_liege switch.data matches 1827.. in switch:game run forceload remove -1912 -6000 -1901 -5916
execute if score #rg_cathedrale_liege switch.data matches 1827.. in minecraft:overworld run forceload remove -1900 -6000 -1888 -5916
execute if score #rg_cathedrale_liege switch.data matches 1827.. in switch:game run forceload remove -1900 -6000 -1888 -5916
execute if score #rg_cathedrale_liege switch.data matches 1827.. in minecraft:overworld run forceload remove -1887 -6000 -1876 -5916
execute if score #rg_cathedrale_liege switch.data matches 1827.. in switch:game run forceload remove -1887 -6000 -1876 -5916
execute if score #rg_cathedrale_liege switch.data matches 1827.. in minecraft:overworld run forceload remove -1875 -6000 -1862 -5916
execute if score #rg_cathedrale_liege switch.data matches 1827.. in switch:game run forceload remove -1875 -6000 -1862 -5916

execute if score #rg_cathedrale_liege switch.data matches 1827.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Cathédrale Saint-Lambert de Liège","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"1","color":"#FFA600"},{"text":"m","color":"#FFE60A"},{"text":"31","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_cathedrale_liege switch.data matches 1827.. run function switch:engine/log_message/apply {message:"Map `Cathédrale Saint-Lambert de Liège` just regenerated!"}

execute if score #rg_cathedrale_liege switch.data matches 1827.. run scoreboard players reset #rg_cathedrale_liege switch.data
execute if score #rg_cathedrale_liege switch.data matches 1.. run schedule function switch:maps/survival/cathedrale_liege/regenerate 1t

