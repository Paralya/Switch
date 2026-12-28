
#> switch:maps/survival/mushroom_plains/regeneration_on_marker
#
# @within	switch:maps/survival/mushroom_plains/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_mushroom_plains_y switch.data

execute if score #rg_mushroom_plains_mod switch.data matches 0 at @s in switch:game run particle cloud -1996 ~0.5 -3939 4 0 30 0 250 force
execute if score #rg_mushroom_plains_mod switch.data matches 0 at @s run clone from minecraft:overworld -2000 ~ -4000 -1992 ~ -3878 to switch:game -2000 ~0 -4000 strict replace force

execute if score #rg_mushroom_plains_mod switch.data matches 1 at @s in switch:game run particle cloud -1987 ~0.5 -3939 4 0 30 0 250 force
execute if score #rg_mushroom_plains_mod switch.data matches 1 at @s run clone from minecraft:overworld -1991 ~ -4000 -1982 ~ -3878 to switch:game -1991 ~0 -4000 strict replace force

execute if score #rg_mushroom_plains_mod switch.data matches 2 at @s in switch:game run particle cloud -1977 ~0.5 -3939 4 0 30 0 250 force
execute if score #rg_mushroom_plains_mod switch.data matches 2 at @s run clone from minecraft:overworld -1981 ~ -4000 -1973 ~ -3878 to switch:game -1981 ~0 -4000 strict replace force

execute if score #rg_mushroom_plains_mod switch.data matches 3 at @s in switch:game run particle cloud -1968 ~0.5 -3939 4 0 30 0 250 force
execute if score #rg_mushroom_plains_mod switch.data matches 3 at @s run clone from minecraft:overworld -1972 ~ -4000 -1963 ~ -3878 to switch:game -1972 ~0 -4000 strict replace force

execute if score #rg_mushroom_plains_mod switch.data matches 4 at @s in switch:game run particle cloud -1958 ~0.5 -3939 4 0 30 0 250 force
execute if score #rg_mushroom_plains_mod switch.data matches 4 at @s run clone from minecraft:overworld -1962 ~ -4000 -1954 ~ -3878 to switch:game -1962 ~0 -4000 strict replace force

execute if score #rg_mushroom_plains_mod switch.data matches 5 at @s in switch:game run particle cloud -1949 ~0.5 -3939 4 0 30 0 250 force
execute if score #rg_mushroom_plains_mod switch.data matches 5 at @s run clone from minecraft:overworld -1953 ~ -4000 -1945 ~ -3878 to switch:game -1953 ~0 -4000 strict replace force

execute if score #rg_mushroom_plains_mod switch.data matches 6 at @s in switch:game run particle cloud -1940 ~0.5 -3939 4 0 30 0 250 force
execute if score #rg_mushroom_plains_mod switch.data matches 6 at @s run clone from minecraft:overworld -1944 ~ -4000 -1935 ~ -3878 to switch:game -1944 ~0 -4000 strict replace force

execute if score #rg_mushroom_plains_mod switch.data matches 7 at @s in switch:game run particle cloud -1930 ~0.5 -3939 4 0 30 0 250 force
execute if score #rg_mushroom_plains_mod switch.data matches 7 at @s run clone from minecraft:overworld -1934 ~ -4000 -1926 ~ -3878 to switch:game -1934 ~0 -4000 strict replace force

execute if score #rg_mushroom_plains_mod switch.data matches 8 at @s in switch:game run particle cloud -1921 ~0.5 -3939 4 0 30 0 250 force
execute if score #rg_mushroom_plains_mod switch.data matches 8 at @s run clone from minecraft:overworld -1925 ~ -4000 -1917 ~ -3878 to switch:game -1925 ~0 -4000 strict replace force

execute if score #rg_mushroom_plains_mod switch.data matches 9 at @s in switch:game run particle cloud -1912 ~0.5 -3939 4 0 30 0 250 force
execute if score #rg_mushroom_plains_mod switch.data matches 9 at @s run clone from minecraft:overworld -1916 ~ -4000 -1907 ~ -3878 to switch:game -1916 ~0 -4000 strict replace force

execute if score #rg_mushroom_plains_mod switch.data matches 10 at @s in switch:game run particle cloud -1902 ~0.5 -3939 4 0 30 0 250 force
execute if score #rg_mushroom_plains_mod switch.data matches 10 at @s run clone from minecraft:overworld -1906 ~ -4000 -1898 ~ -3878 to switch:game -1906 ~0 -4000 strict replace force

execute if score #rg_mushroom_plains_mod switch.data matches 11 at @s in switch:game run particle cloud -1893 ~0.5 -3939 4 0 30 0 250 force
execute if score #rg_mushroom_plains_mod switch.data matches 11 at @s run clone from minecraft:overworld -1897 ~ -4000 -1888 ~ -3878 to switch:game -1897 ~0 -4000 strict replace force

execute if score #rg_mushroom_plains_mod switch.data matches 12 at @s in switch:game run particle cloud -1883 ~0.5 -3939 4 0 30 0 250 force
execute if score #rg_mushroom_plains_mod switch.data matches 12 at @s run clone from minecraft:overworld -1887 ~ -4000 -1878 ~ -3878 to switch:game -1887 ~0 -4000 strict replace force

scoreboard players add #rg_mushroom_plains_mod switch.data 1
execute if score #rg_mushroom_plains_mod switch.data matches 13 in switch:game run kill @e[type=item,x=-1939,y=100,z=-3939,distance=..1000]
execute if score #rg_mushroom_plains_mod switch.data matches 13 run scoreboard players add #rg_mushroom_plains_y switch.data 1
execute if score #rg_mushroom_plains_mod switch.data matches 13 run scoreboard players set #rg_mushroom_plains_mod switch.data 0

kill @s

