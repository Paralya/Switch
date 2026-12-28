
#> switch:maps/survival/sudoku_craft/regeneration_on_marker
#
# @within	switch:maps/survival/sudoku_craft/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_sudoku_craft_y switch.data

execute if score #rg_sudoku_craft_mod switch.data matches 0 at @s in switch:game run particle cloud -1996 ~0.5 -7931 4 0 34 0 250 force
execute if score #rg_sudoku_craft_mod switch.data matches 0 at @s run clone from minecraft:overworld -2000 ~ -8000 -1992 ~ -7862 to switch:game -2000 ~0 -8000 strict replace force

execute if score #rg_sudoku_craft_mod switch.data matches 1 at @s in switch:game run particle cloud -1988 ~0.5 -7931 3 0 34 0 250 force
execute if score #rg_sudoku_craft_mod switch.data matches 1 at @s run clone from minecraft:overworld -1991 ~ -8000 -1984 ~ -7862 to switch:game -1991 ~0 -8000 strict replace force

execute if score #rg_sudoku_craft_mod switch.data matches 2 at @s in switch:game run particle cloud -1979 ~0.5 -7931 4 0 34 0 250 force
execute if score #rg_sudoku_craft_mod switch.data matches 2 at @s run clone from minecraft:overworld -1983 ~ -8000 -1975 ~ -7862 to switch:game -1983 ~0 -8000 strict replace force

execute if score #rg_sudoku_craft_mod switch.data matches 3 at @s in switch:game run particle cloud -1970 ~0.5 -7931 4 0 34 0 250 force
execute if score #rg_sudoku_craft_mod switch.data matches 3 at @s run clone from minecraft:overworld -1974 ~ -8000 -1966 ~ -7862 to switch:game -1974 ~0 -8000 strict replace force

execute if score #rg_sudoku_craft_mod switch.data matches 4 at @s in switch:game run particle cloud -1961 ~0.5 -7931 4 0 34 0 250 force
execute if score #rg_sudoku_craft_mod switch.data matches 4 at @s run clone from minecraft:overworld -1965 ~ -8000 -1957 ~ -7862 to switch:game -1965 ~0 -8000 strict replace force

execute if score #rg_sudoku_craft_mod switch.data matches 5 at @s in switch:game run particle cloud -1953 ~0.5 -7931 3 0 34 0 250 force
execute if score #rg_sudoku_craft_mod switch.data matches 5 at @s run clone from minecraft:overworld -1956 ~ -8000 -1949 ~ -7862 to switch:game -1956 ~0 -8000 strict replace force

execute if score #rg_sudoku_craft_mod switch.data matches 6 at @s in switch:game run particle cloud -1944 ~0.5 -7931 4 0 34 0 250 force
execute if score #rg_sudoku_craft_mod switch.data matches 6 at @s run clone from minecraft:overworld -1948 ~ -8000 -1940 ~ -7862 to switch:game -1948 ~0 -8000 strict replace force

execute if score #rg_sudoku_craft_mod switch.data matches 7 at @s in switch:game run particle cloud -1935 ~0.5 -7931 4 0 34 0 250 force
execute if score #rg_sudoku_craft_mod switch.data matches 7 at @s run clone from minecraft:overworld -1939 ~ -8000 -1931 ~ -7862 to switch:game -1939 ~0 -8000 strict replace force

execute if score #rg_sudoku_craft_mod switch.data matches 8 at @s in switch:game run particle cloud -1927 ~0.5 -7931 3 0 34 0 250 force
execute if score #rg_sudoku_craft_mod switch.data matches 8 at @s run clone from minecraft:overworld -1930 ~ -8000 -1923 ~ -7862 to switch:game -1930 ~0 -8000 strict replace force

execute if score #rg_sudoku_craft_mod switch.data matches 9 at @s in switch:game run particle cloud -1918 ~0.5 -7931 4 0 34 0 250 force
execute if score #rg_sudoku_craft_mod switch.data matches 9 at @s run clone from minecraft:overworld -1922 ~ -8000 -1914 ~ -7862 to switch:game -1922 ~0 -8000 strict replace force

execute if score #rg_sudoku_craft_mod switch.data matches 10 at @s in switch:game run particle cloud -1909 ~0.5 -7931 4 0 34 0 250 force
execute if score #rg_sudoku_craft_mod switch.data matches 10 at @s run clone from minecraft:overworld -1913 ~ -8000 -1905 ~ -7862 to switch:game -1913 ~0 -8000 strict replace force

execute if score #rg_sudoku_craft_mod switch.data matches 11 at @s in switch:game run particle cloud -1900 ~0.5 -7931 4 0 34 0 250 force
execute if score #rg_sudoku_craft_mod switch.data matches 11 at @s run clone from minecraft:overworld -1904 ~ -8000 -1896 ~ -7862 to switch:game -1904 ~0 -8000 strict replace force

execute if score #rg_sudoku_craft_mod switch.data matches 12 at @s in switch:game run particle cloud -1892 ~0.5 -7931 3 0 34 0 250 force
execute if score #rg_sudoku_craft_mod switch.data matches 12 at @s run clone from minecraft:overworld -1895 ~ -8000 -1888 ~ -7862 to switch:game -1895 ~0 -8000 strict replace force

execute if score #rg_sudoku_craft_mod switch.data matches 13 at @s in switch:game run particle cloud -1883 ~0.5 -7931 4 0 34 0 250 force
execute if score #rg_sudoku_craft_mod switch.data matches 13 at @s run clone from minecraft:overworld -1887 ~ -8000 -1878 ~ -7862 to switch:game -1887 ~0 -8000 strict replace force

scoreboard players add #rg_sudoku_craft_mod switch.data 1
execute if score #rg_sudoku_craft_mod switch.data matches 14 in switch:game run kill @e[type=item,x=-1939,y=100,z=-7931,distance=..1000]
execute if score #rg_sudoku_craft_mod switch.data matches 14 run scoreboard players add #rg_sudoku_craft_y switch.data 1
execute if score #rg_sudoku_craft_mod switch.data matches 14 run scoreboard players set #rg_sudoku_craft_mod switch.data 0

kill @s

