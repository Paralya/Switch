
#> switch:maps/survival/cathedrale_liege/regeneration_on_marker
#
# @within	switch:maps/survival/cathedrale_liege/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_cathedrale_liege_y switch.data

execute if score #rg_cathedrale_liege_mod switch.data matches 0 at @s in switch:game run particle cloud -1994 ~0.5 -5958 6 0 21 0 250 force
execute if score #rg_cathedrale_liege_mod switch.data matches 0 at @s run clone from minecraft:overworld -2000 ~ -6000 -1988 ~ -5916 to switch:game -2000 ~0 -6000 strict replace force

execute if score #rg_cathedrale_liege_mod switch.data matches 1 at @s in switch:game run particle cloud -1982 ~0.5 -5958 5 0 21 0 250 force
execute if score #rg_cathedrale_liege_mod switch.data matches 1 at @s run clone from minecraft:overworld -1987 ~ -6000 -1976 ~ -5916 to switch:game -1987 ~0 -6000 strict replace force

execute if score #rg_cathedrale_liege_mod switch.data matches 2 at @s in switch:game run particle cloud -1969 ~0.5 -5958 6 0 21 0 250 force
execute if score #rg_cathedrale_liege_mod switch.data matches 2 at @s run clone from minecraft:overworld -1975 ~ -6000 -1963 ~ -5916 to switch:game -1975 ~0 -6000 strict replace force

execute if score #rg_cathedrale_liege_mod switch.data matches 3 at @s in switch:game run particle cloud -1957 ~0.5 -5958 5 0 21 0 250 force
execute if score #rg_cathedrale_liege_mod switch.data matches 3 at @s run clone from minecraft:overworld -1962 ~ -6000 -1951 ~ -5916 to switch:game -1962 ~0 -6000 strict replace force

execute if score #rg_cathedrale_liege_mod switch.data matches 4 at @s in switch:game run particle cloud -1944 ~0.5 -5958 6 0 21 0 250 force
execute if score #rg_cathedrale_liege_mod switch.data matches 4 at @s run clone from minecraft:overworld -1950 ~ -6000 -1938 ~ -5916 to switch:game -1950 ~0 -6000 strict replace force

execute if score #rg_cathedrale_liege_mod switch.data matches 5 at @s in switch:game run particle cloud -1932 ~0.5 -5958 5 0 21 0 250 force
execute if score #rg_cathedrale_liege_mod switch.data matches 5 at @s run clone from minecraft:overworld -1937 ~ -6000 -1926 ~ -5916 to switch:game -1937 ~0 -6000 strict replace force

execute if score #rg_cathedrale_liege_mod switch.data matches 6 at @s in switch:game run particle cloud -1919 ~0.5 -5958 6 0 21 0 250 force
execute if score #rg_cathedrale_liege_mod switch.data matches 6 at @s run clone from minecraft:overworld -1925 ~ -6000 -1913 ~ -5916 to switch:game -1925 ~0 -6000 strict replace force

execute if score #rg_cathedrale_liege_mod switch.data matches 7 at @s in switch:game run particle cloud -1907 ~0.5 -5958 5 0 21 0 250 force
execute if score #rg_cathedrale_liege_mod switch.data matches 7 at @s run clone from minecraft:overworld -1912 ~ -6000 -1901 ~ -5916 to switch:game -1912 ~0 -6000 strict replace force

execute if score #rg_cathedrale_liege_mod switch.data matches 8 at @s in switch:game run particle cloud -1894 ~0.5 -5958 6 0 21 0 250 force
execute if score #rg_cathedrale_liege_mod switch.data matches 8 at @s run clone from minecraft:overworld -1900 ~ -6000 -1888 ~ -5916 to switch:game -1900 ~0 -6000 strict replace force

execute if score #rg_cathedrale_liege_mod switch.data matches 9 at @s in switch:game run particle cloud -1882 ~0.5 -5958 5 0 21 0 250 force
execute if score #rg_cathedrale_liege_mod switch.data matches 9 at @s run clone from minecraft:overworld -1887 ~ -6000 -1876 ~ -5916 to switch:game -1887 ~0 -6000 strict replace force

execute if score #rg_cathedrale_liege_mod switch.data matches 10 at @s in switch:game run particle cloud -1869 ~0.5 -5958 6 0 21 0 250 force
execute if score #rg_cathedrale_liege_mod switch.data matches 10 at @s run clone from minecraft:overworld -1875 ~ -6000 -1862 ~ -5916 to switch:game -1875 ~0 -6000 strict replace force

scoreboard players add #rg_cathedrale_liege_mod switch.data 1
execute if score #rg_cathedrale_liege_mod switch.data matches 11 in switch:game run kill @e[type=item,x=-1931,y=100,z=-5958,distance=..1000]
execute if score #rg_cathedrale_liege_mod switch.data matches 11 run scoreboard players add #rg_cathedrale_liege_y switch.data 1
execute if score #rg_cathedrale_liege_mod switch.data matches 11 run scoreboard players set #rg_cathedrale_liege_mod switch.data 0

kill @s

