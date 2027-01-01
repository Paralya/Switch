
#> switch:maps/survival/sudoku_craft/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/sudoku_craft/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_sudoku_craft switch.data 1
execute if score #rg_sudoku_craft switch.data matches 1 run data modify storage switch:maps to_regenerate.sudoku_craft set value 2b
execute if score #rg_sudoku_craft switch.data matches 1 in minecraft:overworld run forceload add -2000 -8000 -1992 -7862
execute if score #rg_sudoku_craft switch.data matches 1 in switch:game run forceload add -2000 -8000 -1992 -7862
execute if score #rg_sudoku_craft switch.data matches 1 in minecraft:overworld run forceload add -1991 -8000 -1984 -7862
execute if score #rg_sudoku_craft switch.data matches 1 in switch:game run forceload add -1991 -8000 -1984 -7862
execute if score #rg_sudoku_craft switch.data matches 1 in minecraft:overworld run forceload add -1983 -8000 -1975 -7862
execute if score #rg_sudoku_craft switch.data matches 1 in switch:game run forceload add -1983 -8000 -1975 -7862
execute if score #rg_sudoku_craft switch.data matches 1 in minecraft:overworld run forceload add -1974 -8000 -1966 -7862
execute if score #rg_sudoku_craft switch.data matches 1 in switch:game run forceload add -1974 -8000 -1966 -7862
execute if score #rg_sudoku_craft switch.data matches 1 in minecraft:overworld run forceload add -1965 -8000 -1957 -7862
execute if score #rg_sudoku_craft switch.data matches 1 in switch:game run forceload add -1965 -8000 -1957 -7862
execute if score #rg_sudoku_craft switch.data matches 1 in minecraft:overworld run forceload add -1956 -8000 -1949 -7862
execute if score #rg_sudoku_craft switch.data matches 1 in switch:game run forceload add -1956 -8000 -1949 -7862
execute if score #rg_sudoku_craft switch.data matches 1 in minecraft:overworld run forceload add -1948 -8000 -1940 -7862
execute if score #rg_sudoku_craft switch.data matches 1 in switch:game run forceload add -1948 -8000 -1940 -7862
execute if score #rg_sudoku_craft switch.data matches 1 in minecraft:overworld run forceload add -1939 -8000 -1931 -7862
execute if score #rg_sudoku_craft switch.data matches 1 in switch:game run forceload add -1939 -8000 -1931 -7862
execute if score #rg_sudoku_craft switch.data matches 1 in minecraft:overworld run forceload add -1930 -8000 -1923 -7862
execute if score #rg_sudoku_craft switch.data matches 1 in switch:game run forceload add -1930 -8000 -1923 -7862
execute if score #rg_sudoku_craft switch.data matches 1 in minecraft:overworld run forceload add -1922 -8000 -1914 -7862
execute if score #rg_sudoku_craft switch.data matches 1 in switch:game run forceload add -1922 -8000 -1914 -7862
execute if score #rg_sudoku_craft switch.data matches 1 in minecraft:overworld run forceload add -1913 -8000 -1905 -7862
execute if score #rg_sudoku_craft switch.data matches 1 in switch:game run forceload add -1913 -8000 -1905 -7862
execute if score #rg_sudoku_craft switch.data matches 1 in minecraft:overworld run forceload add -1904 -8000 -1896 -7862
execute if score #rg_sudoku_craft switch.data matches 1 in switch:game run forceload add -1904 -8000 -1896 -7862
execute if score #rg_sudoku_craft switch.data matches 1 in minecraft:overworld run forceload add -1895 -8000 -1888 -7862
execute if score #rg_sudoku_craft switch.data matches 1 in switch:game run forceload add -1895 -8000 -1888 -7862
execute if score #rg_sudoku_craft switch.data matches 1 in minecraft:overworld run forceload add -1887 -8000 -1878 -7862
execute if score #rg_sudoku_craft switch.data matches 1 in switch:game run forceload add -1887 -8000 -1878 -7862

execute if score #rg_sudoku_craft switch.data matches 1 run scoreboard players set #rg_sudoku_craft_y switch.data 100
execute if score #rg_sudoku_craft switch.data matches 1 run scoreboard players set #rg_sudoku_craft_mod switch.data 0
execute if score #rg_sudoku_craft switch.data matches ..1652 summon marker run function switch:maps/survival/sudoku_craft/regeneration_on_marker

execute if score #rg_sudoku_craft switch.data matches 1653.. in switch:game run kill @e[type=item,x=-1939,y=100,z=-7931,distance=..1000]
execute if score #rg_sudoku_craft switch.data matches 1653.. run data remove storage switch:maps to_regenerate.sudoku_craft

execute if score #rg_sudoku_craft switch.data matches 1653.. in minecraft:overworld run forceload remove -2000 -8000 -1992 -7862
execute if score #rg_sudoku_craft switch.data matches 1653.. in switch:game run forceload remove -2000 -8000 -1992 -7862
execute if score #rg_sudoku_craft switch.data matches 1653.. in minecraft:overworld run forceload remove -1991 -8000 -1984 -7862
execute if score #rg_sudoku_craft switch.data matches 1653.. in switch:game run forceload remove -1991 -8000 -1984 -7862
execute if score #rg_sudoku_craft switch.data matches 1653.. in minecraft:overworld run forceload remove -1983 -8000 -1975 -7862
execute if score #rg_sudoku_craft switch.data matches 1653.. in switch:game run forceload remove -1983 -8000 -1975 -7862
execute if score #rg_sudoku_craft switch.data matches 1653.. in minecraft:overworld run forceload remove -1974 -8000 -1966 -7862
execute if score #rg_sudoku_craft switch.data matches 1653.. in switch:game run forceload remove -1974 -8000 -1966 -7862
execute if score #rg_sudoku_craft switch.data matches 1653.. in minecraft:overworld run forceload remove -1965 -8000 -1957 -7862
execute if score #rg_sudoku_craft switch.data matches 1653.. in switch:game run forceload remove -1965 -8000 -1957 -7862
execute if score #rg_sudoku_craft switch.data matches 1653.. in minecraft:overworld run forceload remove -1956 -8000 -1949 -7862
execute if score #rg_sudoku_craft switch.data matches 1653.. in switch:game run forceload remove -1956 -8000 -1949 -7862
execute if score #rg_sudoku_craft switch.data matches 1653.. in minecraft:overworld run forceload remove -1948 -8000 -1940 -7862
execute if score #rg_sudoku_craft switch.data matches 1653.. in switch:game run forceload remove -1948 -8000 -1940 -7862
execute if score #rg_sudoku_craft switch.data matches 1653.. in minecraft:overworld run forceload remove -1939 -8000 -1931 -7862
execute if score #rg_sudoku_craft switch.data matches 1653.. in switch:game run forceload remove -1939 -8000 -1931 -7862
execute if score #rg_sudoku_craft switch.data matches 1653.. in minecraft:overworld run forceload remove -1930 -8000 -1923 -7862
execute if score #rg_sudoku_craft switch.data matches 1653.. in switch:game run forceload remove -1930 -8000 -1923 -7862
execute if score #rg_sudoku_craft switch.data matches 1653.. in minecraft:overworld run forceload remove -1922 -8000 -1914 -7862
execute if score #rg_sudoku_craft switch.data matches 1653.. in switch:game run forceload remove -1922 -8000 -1914 -7862
execute if score #rg_sudoku_craft switch.data matches 1653.. in minecraft:overworld run forceload remove -1913 -8000 -1905 -7862
execute if score #rg_sudoku_craft switch.data matches 1653.. in switch:game run forceload remove -1913 -8000 -1905 -7862
execute if score #rg_sudoku_craft switch.data matches 1653.. in minecraft:overworld run forceload remove -1904 -8000 -1896 -7862
execute if score #rg_sudoku_craft switch.data matches 1653.. in switch:game run forceload remove -1904 -8000 -1896 -7862
execute if score #rg_sudoku_craft switch.data matches 1653.. in minecraft:overworld run forceload remove -1895 -8000 -1888 -7862
execute if score #rg_sudoku_craft switch.data matches 1653.. in switch:game run forceload remove -1895 -8000 -1888 -7862
execute if score #rg_sudoku_craft switch.data matches 1653.. in minecraft:overworld run forceload remove -1887 -8000 -1878 -7862
execute if score #rg_sudoku_craft switch.data matches 1653.. in switch:game run forceload remove -1887 -8000 -1878 -7862

execute if score #rg_sudoku_craft switch.data matches 1653.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Sudoku Craft","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"1","color":"#FFA600"},{"text":"m","color":"#FFE60A"},{"text":"22","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_sudoku_craft switch.data matches 1653.. run function switch:engine/log_message/apply {message:"Map `Sudoku Craft` just regenerated!"}

execute if score #rg_sudoku_craft switch.data matches 1653.. run scoreboard players reset #rg_sudoku_craft switch.data
execute if score #rg_sudoku_craft switch.data matches 1.. run schedule function switch:maps/survival/sudoku_craft/regenerate 1t

