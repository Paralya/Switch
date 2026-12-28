
#> switch:maps/survival/hider_mansion/regeneration_on_marker
#
# @within	switch:maps/survival/hider_mansion/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_hider_mansion_y switch.data

execute if score #rg_hider_mansion_mod switch.data matches 0 at @s in switch:game run particle cloud -1997 ~0.5 8080 3 0 40 0 250 force
execute if score #rg_hider_mansion_mod switch.data matches 0 at @s run clone from minecraft:overworld -2000 ~ 8000 -1993 ~ 8160 to switch:game -2000 ~0 8000 strict replace force

execute if score #rg_hider_mansion_mod switch.data matches 1 at @s in switch:game run particle cloud -1989 ~0.5 8080 3 0 40 0 250 force
execute if score #rg_hider_mansion_mod switch.data matches 1 at @s run clone from minecraft:overworld -1992 ~ 8000 -1985 ~ 8160 to switch:game -1992 ~0 8000 strict replace force

execute if score #rg_hider_mansion_mod switch.data matches 2 at @s in switch:game run particle cloud -1981 ~0.5 8080 3 0 40 0 250 force
execute if score #rg_hider_mansion_mod switch.data matches 2 at @s run clone from minecraft:overworld -1984 ~ 8000 -1977 ~ 8160 to switch:game -1984 ~0 8000 strict replace force

execute if score #rg_hider_mansion_mod switch.data matches 3 at @s in switch:game run particle cloud -1973 ~0.5 8080 3 0 40 0 250 force
execute if score #rg_hider_mansion_mod switch.data matches 3 at @s run clone from minecraft:overworld -1976 ~ 8000 -1969 ~ 8160 to switch:game -1976 ~0 8000 strict replace force

execute if score #rg_hider_mansion_mod switch.data matches 4 at @s in switch:game run particle cloud -1965 ~0.5 8080 3 0 40 0 250 force
execute if score #rg_hider_mansion_mod switch.data matches 4 at @s run clone from minecraft:overworld -1968 ~ 8000 -1961 ~ 8160 to switch:game -1968 ~0 8000 strict replace force

execute if score #rg_hider_mansion_mod switch.data matches 5 at @s in switch:game run particle cloud -1956 ~0.5 8080 4 0 40 0 250 force
execute if score #rg_hider_mansion_mod switch.data matches 5 at @s run clone from minecraft:overworld -1960 ~ 8000 -1952 ~ 8160 to switch:game -1960 ~0 8000 strict replace force

execute if score #rg_hider_mansion_mod switch.data matches 6 at @s in switch:game run particle cloud -1948 ~0.5 8080 3 0 40 0 250 force
execute if score #rg_hider_mansion_mod switch.data matches 6 at @s run clone from minecraft:overworld -1951 ~ 8000 -1944 ~ 8160 to switch:game -1951 ~0 8000 strict replace force

execute if score #rg_hider_mansion_mod switch.data matches 7 at @s in switch:game run particle cloud -1940 ~0.5 8080 3 0 40 0 250 force
execute if score #rg_hider_mansion_mod switch.data matches 7 at @s run clone from minecraft:overworld -1943 ~ 8000 -1936 ~ 8160 to switch:game -1943 ~0 8000 strict replace force

execute if score #rg_hider_mansion_mod switch.data matches 8 at @s in switch:game run particle cloud -1932 ~0.5 8080 3 0 40 0 250 force
execute if score #rg_hider_mansion_mod switch.data matches 8 at @s run clone from minecraft:overworld -1935 ~ 8000 -1928 ~ 8160 to switch:game -1935 ~0 8000 strict replace force

execute if score #rg_hider_mansion_mod switch.data matches 9 at @s in switch:game run particle cloud -1924 ~0.5 8080 3 0 40 0 250 force
execute if score #rg_hider_mansion_mod switch.data matches 9 at @s run clone from minecraft:overworld -1927 ~ 8000 -1920 ~ 8160 to switch:game -1927 ~0 8000 strict replace force

execute if score #rg_hider_mansion_mod switch.data matches 10 at @s in switch:game run particle cloud -1916 ~0.5 8080 3 0 40 0 250 force
execute if score #rg_hider_mansion_mod switch.data matches 10 at @s run clone from minecraft:overworld -1919 ~ 8000 -1912 ~ 8160 to switch:game -1919 ~0 8000 strict replace force

execute if score #rg_hider_mansion_mod switch.data matches 11 at @s in switch:game run particle cloud -1908 ~0.5 8080 3 0 40 0 250 force
execute if score #rg_hider_mansion_mod switch.data matches 11 at @s run clone from minecraft:overworld -1911 ~ 8000 -1904 ~ 8160 to switch:game -1911 ~0 8000 strict replace force

execute if score #rg_hider_mansion_mod switch.data matches 12 at @s in switch:game run particle cloud -1900 ~0.5 8080 3 0 40 0 250 force
execute if score #rg_hider_mansion_mod switch.data matches 12 at @s run clone from minecraft:overworld -1903 ~ 8000 -1896 ~ 8160 to switch:game -1903 ~0 8000 strict replace force

execute if score #rg_hider_mansion_mod switch.data matches 13 at @s in switch:game run particle cloud -1892 ~0.5 8080 3 0 40 0 250 force
execute if score #rg_hider_mansion_mod switch.data matches 13 at @s run clone from minecraft:overworld -1895 ~ 8000 -1888 ~ 8160 to switch:game -1895 ~0 8000 strict replace force

execute if score #rg_hider_mansion_mod switch.data matches 14 at @s in switch:game run particle cloud -1884 ~0.5 8080 3 0 40 0 250 force
execute if score #rg_hider_mansion_mod switch.data matches 14 at @s run clone from minecraft:overworld -1887 ~ 8000 -1880 ~ 8160 to switch:game -1887 ~0 8000 strict replace force

execute if score #rg_hider_mansion_mod switch.data matches 15 at @s in switch:game run particle cloud -1875 ~0.5 8080 4 0 40 0 250 force
execute if score #rg_hider_mansion_mod switch.data matches 15 at @s run clone from minecraft:overworld -1879 ~ 8000 -1871 ~ 8160 to switch:game -1879 ~0 8000 strict replace force

execute if score #rg_hider_mansion_mod switch.data matches 16 at @s in switch:game run particle cloud -1867 ~0.5 8080 3 0 40 0 250 force
execute if score #rg_hider_mansion_mod switch.data matches 16 at @s run clone from minecraft:overworld -1870 ~ 8000 -1863 ~ 8160 to switch:game -1870 ~0 8000 strict replace force

execute if score #rg_hider_mansion_mod switch.data matches 17 at @s in switch:game run particle cloud -1859 ~0.5 8080 3 0 40 0 250 force
execute if score #rg_hider_mansion_mod switch.data matches 17 at @s run clone from minecraft:overworld -1862 ~ 8000 -1855 ~ 8160 to switch:game -1862 ~0 8000 strict replace force

execute if score #rg_hider_mansion_mod switch.data matches 18 at @s in switch:game run particle cloud -1851 ~0.5 8080 3 0 40 0 250 force
execute if score #rg_hider_mansion_mod switch.data matches 18 at @s run clone from minecraft:overworld -1854 ~ 8000 -1847 ~ 8160 to switch:game -1854 ~0 8000 strict replace force

execute if score #rg_hider_mansion_mod switch.data matches 19 at @s in switch:game run particle cloud -1843 ~0.5 8080 3 0 40 0 250 force
execute if score #rg_hider_mansion_mod switch.data matches 19 at @s run clone from minecraft:overworld -1846 ~ 8000 -1839 ~ 8160 to switch:game -1846 ~0 8000 strict replace force

execute if score #rg_hider_mansion_mod switch.data matches 20 at @s in switch:game run particle cloud -1834 ~0.5 8080 4 0 40 0 250 force
execute if score #rg_hider_mansion_mod switch.data matches 20 at @s run clone from minecraft:overworld -1838 ~ 8000 -1830 ~ 8160 to switch:game -1838 ~0 8000 strict replace force

scoreboard players add #rg_hider_mansion_mod switch.data 1
execute if score #rg_hider_mansion_mod switch.data matches 21 in switch:game run kill @e[type=item,x=-1915,y=100,z=8080,distance=..1000]
execute if score #rg_hider_mansion_mod switch.data matches 21 run scoreboard players add #rg_hider_mansion_y switch.data 1
execute if score #rg_hider_mansion_mod switch.data matches 21 run scoreboard players set #rg_hider_mansion_mod switch.data 0

kill @s

