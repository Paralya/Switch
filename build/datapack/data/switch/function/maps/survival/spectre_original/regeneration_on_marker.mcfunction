
#> switch:maps/survival/spectre_original/regeneration_on_marker
#
# @within	switch:maps/survival/spectre_original/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_spectre_original_y switch.data

execute if score #rg_spectre_original_mod switch.data matches 0 at @s in switch:game run particle cloud -1996 ~0.5 2047 4 0 23 0 250 force
execute if score #rg_spectre_original_mod switch.data matches 0 at @s run clone from minecraft:overworld -2000 ~ 2000 -1991 ~ 2095 to switch:game -2000 ~0 2000 strict replace force

execute if score #rg_spectre_original_mod switch.data matches 1 at @s in switch:game run particle cloud -1986 ~0.5 2047 4 0 23 0 250 force
execute if score #rg_spectre_original_mod switch.data matches 1 at @s run clone from minecraft:overworld -1990 ~ 2000 -1982 ~ 2095 to switch:game -1990 ~0 2000 strict replace force

execute if score #rg_spectre_original_mod switch.data matches 2 at @s in switch:game run particle cloud -1977 ~0.5 2047 4 0 23 0 250 force
execute if score #rg_spectre_original_mod switch.data matches 2 at @s run clone from minecraft:overworld -1981 ~ 2000 -1972 ~ 2095 to switch:game -1981 ~0 2000 strict replace force

execute if score #rg_spectre_original_mod switch.data matches 3 at @s in switch:game run particle cloud -1967 ~0.5 2047 4 0 23 0 250 force
execute if score #rg_spectre_original_mod switch.data matches 3 at @s run clone from minecraft:overworld -1971 ~ 2000 -1963 ~ 2095 to switch:game -1971 ~0 2000 strict replace force

execute if score #rg_spectre_original_mod switch.data matches 4 at @s in switch:game run particle cloud -1958 ~0.5 2047 4 0 23 0 250 force
execute if score #rg_spectre_original_mod switch.data matches 4 at @s run clone from minecraft:overworld -1962 ~ 2000 -1953 ~ 2095 to switch:game -1962 ~0 2000 strict replace force

execute if score #rg_spectre_original_mod switch.data matches 5 at @s in switch:game run particle cloud -1948 ~0.5 2047 4 0 23 0 250 force
execute if score #rg_spectre_original_mod switch.data matches 5 at @s run clone from minecraft:overworld -1952 ~ 2000 -1944 ~ 2095 to switch:game -1952 ~0 2000 strict replace force

execute if score #rg_spectre_original_mod switch.data matches 6 at @s in switch:game run particle cloud -1939 ~0.5 2047 4 0 23 0 250 force
execute if score #rg_spectre_original_mod switch.data matches 6 at @s run clone from minecraft:overworld -1943 ~ 2000 -1934 ~ 2095 to switch:game -1943 ~0 2000 strict replace force

execute if score #rg_spectre_original_mod switch.data matches 7 at @s in switch:game run particle cloud -1929 ~0.5 2047 4 0 23 0 250 force
execute if score #rg_spectre_original_mod switch.data matches 7 at @s run clone from minecraft:overworld -1933 ~ 2000 -1925 ~ 2095 to switch:game -1933 ~0 2000 strict replace force

execute if score #rg_spectre_original_mod switch.data matches 8 at @s in switch:game run particle cloud -1919 ~0.5 2047 5 0 23 0 250 force
execute if score #rg_spectre_original_mod switch.data matches 8 at @s run clone from minecraft:overworld -1924 ~ 2000 -1914 ~ 2095 to switch:game -1924 ~0 2000 strict replace force

scoreboard players add #rg_spectre_original_mod switch.data 1
execute if score #rg_spectre_original_mod switch.data matches 9 in switch:game run kill @e[type=item,x=-1957,y=100,z=2047,distance=..1000]
execute if score #rg_spectre_original_mod switch.data matches 9 run scoreboard players add #rg_spectre_original_y switch.data 1
execute if score #rg_spectre_original_mod switch.data matches 9 run scoreboard players set #rg_spectre_original_mod switch.data 0

kill @s

