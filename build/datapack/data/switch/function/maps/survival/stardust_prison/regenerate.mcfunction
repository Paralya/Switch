
#> switch:maps/survival/stardust_prison/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/stardust_prison/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_stardust_prison switch.data 1
execute if score #rg_stardust_prison switch.data matches 1 run data modify storage switch:maps to_regenerate.stardust_prison set value 2b
execute if score #rg_stardust_prison switch.data matches 1 in minecraft:overworld run forceload add -2000 -10000 -1994 -9822
execute if score #rg_stardust_prison switch.data matches 1 in switch:game run forceload add -2000 -10000 -1994 -9822
execute if score #rg_stardust_prison switch.data matches 1 in minecraft:overworld run forceload add -1993 -10000 -1986 -9822
execute if score #rg_stardust_prison switch.data matches 1 in switch:game run forceload add -1993 -10000 -1986 -9822
execute if score #rg_stardust_prison switch.data matches 1 in minecraft:overworld run forceload add -1985 -10000 -1979 -9822
execute if score #rg_stardust_prison switch.data matches 1 in switch:game run forceload add -1985 -10000 -1979 -9822
execute if score #rg_stardust_prison switch.data matches 1 in minecraft:overworld run forceload add -1978 -10000 -1972 -9822
execute if score #rg_stardust_prison switch.data matches 1 in switch:game run forceload add -1978 -10000 -1972 -9822
execute if score #rg_stardust_prison switch.data matches 1 in minecraft:overworld run forceload add -1971 -10000 -1964 -9822
execute if score #rg_stardust_prison switch.data matches 1 in switch:game run forceload add -1971 -10000 -1964 -9822
execute if score #rg_stardust_prison switch.data matches 1 in minecraft:overworld run forceload add -1963 -10000 -1957 -9822
execute if score #rg_stardust_prison switch.data matches 1 in switch:game run forceload add -1963 -10000 -1957 -9822
execute if score #rg_stardust_prison switch.data matches 1 in minecraft:overworld run forceload add -1956 -10000 -1950 -9822
execute if score #rg_stardust_prison switch.data matches 1 in switch:game run forceload add -1956 -10000 -1950 -9822
execute if score #rg_stardust_prison switch.data matches 1 in minecraft:overworld run forceload add -1949 -10000 -1942 -9822
execute if score #rg_stardust_prison switch.data matches 1 in switch:game run forceload add -1949 -10000 -1942 -9822
execute if score #rg_stardust_prison switch.data matches 1 in minecraft:overworld run forceload add -1941 -10000 -1935 -9822
execute if score #rg_stardust_prison switch.data matches 1 in switch:game run forceload add -1941 -10000 -1935 -9822
execute if score #rg_stardust_prison switch.data matches 1 in minecraft:overworld run forceload add -1934 -10000 -1928 -9822
execute if score #rg_stardust_prison switch.data matches 1 in switch:game run forceload add -1934 -10000 -1928 -9822
execute if score #rg_stardust_prison switch.data matches 1 in minecraft:overworld run forceload add -1927 -10000 -1920 -9822
execute if score #rg_stardust_prison switch.data matches 1 in switch:game run forceload add -1927 -10000 -1920 -9822
execute if score #rg_stardust_prison switch.data matches 1 in minecraft:overworld run forceload add -1919 -10000 -1913 -9822
execute if score #rg_stardust_prison switch.data matches 1 in switch:game run forceload add -1919 -10000 -1913 -9822
execute if score #rg_stardust_prison switch.data matches 1 in minecraft:overworld run forceload add -1912 -10000 -1906 -9822
execute if score #rg_stardust_prison switch.data matches 1 in switch:game run forceload add -1912 -10000 -1906 -9822
execute if score #rg_stardust_prison switch.data matches 1 in minecraft:overworld run forceload add -1905 -10000 -1898 -9822
execute if score #rg_stardust_prison switch.data matches 1 in switch:game run forceload add -1905 -10000 -1898 -9822
execute if score #rg_stardust_prison switch.data matches 1 in minecraft:overworld run forceload add -1897 -10000 -1891 -9822
execute if score #rg_stardust_prison switch.data matches 1 in switch:game run forceload add -1897 -10000 -1891 -9822
execute if score #rg_stardust_prison switch.data matches 1 in minecraft:overworld run forceload add -1890 -10000 -1884 -9822
execute if score #rg_stardust_prison switch.data matches 1 in switch:game run forceload add -1890 -10000 -1884 -9822
execute if score #rg_stardust_prison switch.data matches 1 in minecraft:overworld run forceload add -1883 -10000 -1876 -9822
execute if score #rg_stardust_prison switch.data matches 1 in switch:game run forceload add -1883 -10000 -1876 -9822
execute if score #rg_stardust_prison switch.data matches 1 in minecraft:overworld run forceload add -1875 -10000 -1868 -9822
execute if score #rg_stardust_prison switch.data matches 1 in switch:game run forceload add -1875 -10000 -1868 -9822

execute if score #rg_stardust_prison switch.data matches 1 run scoreboard players set #rg_stardust_prison_y switch.data 100
execute if score #rg_stardust_prison switch.data matches 1 run scoreboard players set #rg_stardust_prison_mod switch.data 0
execute if score #rg_stardust_prison switch.data matches ..1044 summon marker run function switch:maps/survival/stardust_prison/regeneration_on_marker

execute if score #rg_stardust_prison switch.data matches 1045.. in switch:game run kill @e[type=item,x=-1934,y=100,z=-9911,distance=..1000]
execute if score #rg_stardust_prison switch.data matches 1045.. run data remove storage switch:maps to_regenerate.stardust_prison

execute if score #rg_stardust_prison switch.data matches 1045.. in minecraft:overworld run forceload remove -2000 -10000 -1994 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in switch:game run forceload remove -2000 -10000 -1994 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in minecraft:overworld run forceload remove -1993 -10000 -1986 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in switch:game run forceload remove -1993 -10000 -1986 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in minecraft:overworld run forceload remove -1985 -10000 -1979 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in switch:game run forceload remove -1985 -10000 -1979 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in minecraft:overworld run forceload remove -1978 -10000 -1972 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in switch:game run forceload remove -1978 -10000 -1972 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in minecraft:overworld run forceload remove -1971 -10000 -1964 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in switch:game run forceload remove -1971 -10000 -1964 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in minecraft:overworld run forceload remove -1963 -10000 -1957 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in switch:game run forceload remove -1963 -10000 -1957 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in minecraft:overworld run forceload remove -1956 -10000 -1950 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in switch:game run forceload remove -1956 -10000 -1950 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in minecraft:overworld run forceload remove -1949 -10000 -1942 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in switch:game run forceload remove -1949 -10000 -1942 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in minecraft:overworld run forceload remove -1941 -10000 -1935 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in switch:game run forceload remove -1941 -10000 -1935 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in minecraft:overworld run forceload remove -1934 -10000 -1928 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in switch:game run forceload remove -1934 -10000 -1928 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in minecraft:overworld run forceload remove -1927 -10000 -1920 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in switch:game run forceload remove -1927 -10000 -1920 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in minecraft:overworld run forceload remove -1919 -10000 -1913 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in switch:game run forceload remove -1919 -10000 -1913 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in minecraft:overworld run forceload remove -1912 -10000 -1906 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in switch:game run forceload remove -1912 -10000 -1906 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in minecraft:overworld run forceload remove -1905 -10000 -1898 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in switch:game run forceload remove -1905 -10000 -1898 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in minecraft:overworld run forceload remove -1897 -10000 -1891 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in switch:game run forceload remove -1897 -10000 -1891 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in minecraft:overworld run forceload remove -1890 -10000 -1884 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in switch:game run forceload remove -1890 -10000 -1884 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in minecraft:overworld run forceload remove -1883 -10000 -1876 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in switch:game run forceload remove -1883 -10000 -1876 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in minecraft:overworld run forceload remove -1875 -10000 -1868 -9822
execute if score #rg_stardust_prison switch.data matches 1045.. in switch:game run forceload remove -1875 -10000 -1868 -9822

execute if score #rg_stardust_prison switch.data matches 1045.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Stardust Prison","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"52","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_stardust_prison switch.data matches 1045.. run function switch:engine/log_message/apply {message:"Map `Stardust Prison` just regenerated!"}

execute if score #rg_stardust_prison switch.data matches 1045.. run scoreboard players reset #rg_stardust_prison switch.data
execute if score #rg_stardust_prison switch.data matches 1.. run schedule function switch:maps/survival/stardust_prison/regenerate 1t

