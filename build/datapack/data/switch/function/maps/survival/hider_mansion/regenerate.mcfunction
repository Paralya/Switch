
#> switch:maps/survival/hider_mansion/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/hider_mansion/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_hider_mansion switch.data 1
execute if score #rg_hider_mansion switch.data matches 1 run data modify storage switch:maps to_regenerate.hider_mansion set value 2b
execute if score #rg_hider_mansion switch.data matches 1 in minecraft:overworld run forceload add -2000 8000 -1993 8160
execute if score #rg_hider_mansion switch.data matches 1 in switch:game run forceload add -2000 8000 -1993 8160
execute if score #rg_hider_mansion switch.data matches 1 in minecraft:overworld run forceload add -1992 8000 -1985 8160
execute if score #rg_hider_mansion switch.data matches 1 in switch:game run forceload add -1992 8000 -1985 8160
execute if score #rg_hider_mansion switch.data matches 1 in minecraft:overworld run forceload add -1984 8000 -1977 8160
execute if score #rg_hider_mansion switch.data matches 1 in switch:game run forceload add -1984 8000 -1977 8160
execute if score #rg_hider_mansion switch.data matches 1 in minecraft:overworld run forceload add -1976 8000 -1969 8160
execute if score #rg_hider_mansion switch.data matches 1 in switch:game run forceload add -1976 8000 -1969 8160
execute if score #rg_hider_mansion switch.data matches 1 in minecraft:overworld run forceload add -1968 8000 -1961 8160
execute if score #rg_hider_mansion switch.data matches 1 in switch:game run forceload add -1968 8000 -1961 8160
execute if score #rg_hider_mansion switch.data matches 1 in minecraft:overworld run forceload add -1960 8000 -1952 8160
execute if score #rg_hider_mansion switch.data matches 1 in switch:game run forceload add -1960 8000 -1952 8160
execute if score #rg_hider_mansion switch.data matches 1 in minecraft:overworld run forceload add -1951 8000 -1944 8160
execute if score #rg_hider_mansion switch.data matches 1 in switch:game run forceload add -1951 8000 -1944 8160
execute if score #rg_hider_mansion switch.data matches 1 in minecraft:overworld run forceload add -1943 8000 -1936 8160
execute if score #rg_hider_mansion switch.data matches 1 in switch:game run forceload add -1943 8000 -1936 8160
execute if score #rg_hider_mansion switch.data matches 1 in minecraft:overworld run forceload add -1935 8000 -1928 8160
execute if score #rg_hider_mansion switch.data matches 1 in switch:game run forceload add -1935 8000 -1928 8160
execute if score #rg_hider_mansion switch.data matches 1 in minecraft:overworld run forceload add -1927 8000 -1920 8160
execute if score #rg_hider_mansion switch.data matches 1 in switch:game run forceload add -1927 8000 -1920 8160
execute if score #rg_hider_mansion switch.data matches 1 in minecraft:overworld run forceload add -1919 8000 -1912 8160
execute if score #rg_hider_mansion switch.data matches 1 in switch:game run forceload add -1919 8000 -1912 8160
execute if score #rg_hider_mansion switch.data matches 1 in minecraft:overworld run forceload add -1911 8000 -1904 8160
execute if score #rg_hider_mansion switch.data matches 1 in switch:game run forceload add -1911 8000 -1904 8160
execute if score #rg_hider_mansion switch.data matches 1 in minecraft:overworld run forceload add -1903 8000 -1896 8160
execute if score #rg_hider_mansion switch.data matches 1 in switch:game run forceload add -1903 8000 -1896 8160
execute if score #rg_hider_mansion switch.data matches 1 in minecraft:overworld run forceload add -1895 8000 -1888 8160
execute if score #rg_hider_mansion switch.data matches 1 in switch:game run forceload add -1895 8000 -1888 8160
execute if score #rg_hider_mansion switch.data matches 1 in minecraft:overworld run forceload add -1887 8000 -1880 8160
execute if score #rg_hider_mansion switch.data matches 1 in switch:game run forceload add -1887 8000 -1880 8160
execute if score #rg_hider_mansion switch.data matches 1 in minecraft:overworld run forceload add -1879 8000 -1871 8160
execute if score #rg_hider_mansion switch.data matches 1 in switch:game run forceload add -1879 8000 -1871 8160
execute if score #rg_hider_mansion switch.data matches 1 in minecraft:overworld run forceload add -1870 8000 -1863 8160
execute if score #rg_hider_mansion switch.data matches 1 in switch:game run forceload add -1870 8000 -1863 8160
execute if score #rg_hider_mansion switch.data matches 1 in minecraft:overworld run forceload add -1862 8000 -1855 8160
execute if score #rg_hider_mansion switch.data matches 1 in switch:game run forceload add -1862 8000 -1855 8160
execute if score #rg_hider_mansion switch.data matches 1 in minecraft:overworld run forceload add -1854 8000 -1847 8160
execute if score #rg_hider_mansion switch.data matches 1 in switch:game run forceload add -1854 8000 -1847 8160
execute if score #rg_hider_mansion switch.data matches 1 in minecraft:overworld run forceload add -1846 8000 -1839 8160
execute if score #rg_hider_mansion switch.data matches 1 in switch:game run forceload add -1846 8000 -1839 8160
execute if score #rg_hider_mansion switch.data matches 1 in minecraft:overworld run forceload add -1838 8000 -1830 8160
execute if score #rg_hider_mansion switch.data matches 1 in switch:game run forceload add -1838 8000 -1830 8160

execute if score #rg_hider_mansion switch.data matches 1 run scoreboard players set #rg_hider_mansion_y switch.data 100
execute if score #rg_hider_mansion switch.data matches 1 run scoreboard players set #rg_hider_mansion_mod switch.data 0
execute if score #rg_hider_mansion switch.data matches ..1491 summon marker run function switch:maps/survival/hider_mansion/regeneration_on_marker

execute if score #rg_hider_mansion switch.data matches 1492.. in switch:game run kill @e[type=item,x=-1915,y=100,z=8080,distance=..1000]
execute if score #rg_hider_mansion switch.data matches 1492.. run data remove storage switch:maps to_regenerate.hider_mansion

execute if score #rg_hider_mansion switch.data matches 1492.. in minecraft:overworld run forceload remove -2000 8000 -1993 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in switch:game run forceload remove -2000 8000 -1993 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in minecraft:overworld run forceload remove -1992 8000 -1985 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in switch:game run forceload remove -1992 8000 -1985 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in minecraft:overworld run forceload remove -1984 8000 -1977 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in switch:game run forceload remove -1984 8000 -1977 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in minecraft:overworld run forceload remove -1976 8000 -1969 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in switch:game run forceload remove -1976 8000 -1969 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in minecraft:overworld run forceload remove -1968 8000 -1961 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in switch:game run forceload remove -1968 8000 -1961 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in minecraft:overworld run forceload remove -1960 8000 -1952 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in switch:game run forceload remove -1960 8000 -1952 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in minecraft:overworld run forceload remove -1951 8000 -1944 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in switch:game run forceload remove -1951 8000 -1944 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in minecraft:overworld run forceload remove -1943 8000 -1936 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in switch:game run forceload remove -1943 8000 -1936 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in minecraft:overworld run forceload remove -1935 8000 -1928 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in switch:game run forceload remove -1935 8000 -1928 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in minecraft:overworld run forceload remove -1927 8000 -1920 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in switch:game run forceload remove -1927 8000 -1920 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in minecraft:overworld run forceload remove -1919 8000 -1912 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in switch:game run forceload remove -1919 8000 -1912 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in minecraft:overworld run forceload remove -1911 8000 -1904 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in switch:game run forceload remove -1911 8000 -1904 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in minecraft:overworld run forceload remove -1903 8000 -1896 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in switch:game run forceload remove -1903 8000 -1896 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in minecraft:overworld run forceload remove -1895 8000 -1888 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in switch:game run forceload remove -1895 8000 -1888 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in minecraft:overworld run forceload remove -1887 8000 -1880 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in switch:game run forceload remove -1887 8000 -1880 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in minecraft:overworld run forceload remove -1879 8000 -1871 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in switch:game run forceload remove -1879 8000 -1871 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in minecraft:overworld run forceload remove -1870 8000 -1863 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in switch:game run forceload remove -1870 8000 -1863 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in minecraft:overworld run forceload remove -1862 8000 -1855 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in switch:game run forceload remove -1862 8000 -1855 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in minecraft:overworld run forceload remove -1854 8000 -1847 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in switch:game run forceload remove -1854 8000 -1847 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in minecraft:overworld run forceload remove -1846 8000 -1839 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in switch:game run forceload remove -1846 8000 -1839 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in minecraft:overworld run forceload remove -1838 8000 -1830 8160
execute if score #rg_hider_mansion switch.data matches 1492.. in switch:game run forceload remove -1838 8000 -1830 8160

execute if score #rg_hider_mansion switch.data matches 1492.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Hider Mansion","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"1","color":"#FFA600"},{"text":"m","color":"#FFE60A"},{"text":"14","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_hider_mansion switch.data matches 1492.. run function switch:engine/log_message/apply {message:"Map `Hider Mansion` just regenerated!"}

execute if score #rg_hider_mansion switch.data matches 1492.. run scoreboard players reset #rg_hider_mansion switch.data
execute if score #rg_hider_mansion switch.data matches 1.. run schedule function switch:maps/survival/hider_mansion/regenerate 1t

