
#> switch:maps/survival/ctf_forest_castles/regeneration_on_marker
#
# @within	switch:maps/survival/ctf_forest_castles/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_ctf_forest_castles_y switch.data

execute if score #rg_ctf_forest_castles_mod switch.data matches 0 at @s in switch:game run particle cloud -11998 ~0.5 -11892 2 0 54 0 250 force
execute if score #rg_ctf_forest_castles_mod switch.data matches 0 at @s run clone from minecraft:overworld -12000 ~ -12000 -11995 ~ -11784 to switch:game -12000 ~0 -12000 strict replace force

execute if score #rg_ctf_forest_castles_mod switch.data matches 1 at @s in switch:game run particle cloud -11992 ~0.5 -11892 2 0 54 0 250 force
execute if score #rg_ctf_forest_castles_mod switch.data matches 1 at @s run clone from minecraft:overworld -11994 ~ -12000 -11989 ~ -11784 to switch:game -11994 ~0 -12000 strict replace force

execute if score #rg_ctf_forest_castles_mod switch.data matches 2 at @s in switch:game run particle cloud -11986 ~0.5 -11892 2 0 54 0 250 force
execute if score #rg_ctf_forest_castles_mod switch.data matches 2 at @s run clone from minecraft:overworld -11988 ~ -12000 -11983 ~ -11784 to switch:game -11988 ~0 -12000 strict replace force

execute if score #rg_ctf_forest_castles_mod switch.data matches 3 at @s in switch:game run particle cloud -11980 ~0.5 -11892 2 0 54 0 250 force
execute if score #rg_ctf_forest_castles_mod switch.data matches 3 at @s run clone from minecraft:overworld -11982 ~ -12000 -11977 ~ -11784 to switch:game -11982 ~0 -12000 strict replace force

execute if score #rg_ctf_forest_castles_mod switch.data matches 4 at @s in switch:game run particle cloud -11974 ~0.5 -11892 2 0 54 0 250 force
execute if score #rg_ctf_forest_castles_mod switch.data matches 4 at @s run clone from minecraft:overworld -11976 ~ -12000 -11971 ~ -11784 to switch:game -11976 ~0 -12000 strict replace force

execute if score #rg_ctf_forest_castles_mod switch.data matches 5 at @s in switch:game run particle cloud -11968 ~0.5 -11892 2 0 54 0 250 force
execute if score #rg_ctf_forest_castles_mod switch.data matches 5 at @s run clone from minecraft:overworld -11970 ~ -12000 -11965 ~ -11784 to switch:game -11970 ~0 -12000 strict replace force

execute if score #rg_ctf_forest_castles_mod switch.data matches 6 at @s in switch:game run particle cloud -11962 ~0.5 -11892 2 0 54 0 250 force
execute if score #rg_ctf_forest_castles_mod switch.data matches 6 at @s run clone from minecraft:overworld -11964 ~ -12000 -11959 ~ -11784 to switch:game -11964 ~0 -12000 strict replace force

execute if score #rg_ctf_forest_castles_mod switch.data matches 7 at @s in switch:game run particle cloud -11956 ~0.5 -11892 2 0 54 0 250 force
execute if score #rg_ctf_forest_castles_mod switch.data matches 7 at @s run clone from minecraft:overworld -11958 ~ -12000 -11953 ~ -11784 to switch:game -11958 ~0 -12000 strict replace force

execute if score #rg_ctf_forest_castles_mod switch.data matches 8 at @s in switch:game run particle cloud -11950 ~0.5 -11892 2 0 54 0 250 force
execute if score #rg_ctf_forest_castles_mod switch.data matches 8 at @s run clone from minecraft:overworld -11952 ~ -12000 -11948 ~ -11784 to switch:game -11952 ~0 -12000 strict replace force

execute if score #rg_ctf_forest_castles_mod switch.data matches 9 at @s in switch:game run particle cloud -11945 ~0.5 -11892 2 0 54 0 250 force
execute if score #rg_ctf_forest_castles_mod switch.data matches 9 at @s run clone from minecraft:overworld -11947 ~ -12000 -11942 ~ -11784 to switch:game -11947 ~0 -12000 strict replace force

execute if score #rg_ctf_forest_castles_mod switch.data matches 10 at @s in switch:game run particle cloud -11939 ~0.5 -11892 2 0 54 0 250 force
execute if score #rg_ctf_forest_castles_mod switch.data matches 10 at @s run clone from minecraft:overworld -11941 ~ -12000 -11936 ~ -11784 to switch:game -11941 ~0 -12000 strict replace force

execute if score #rg_ctf_forest_castles_mod switch.data matches 11 at @s in switch:game run particle cloud -11933 ~0.5 -11892 2 0 54 0 250 force
execute if score #rg_ctf_forest_castles_mod switch.data matches 11 at @s run clone from minecraft:overworld -11935 ~ -12000 -11930 ~ -11784 to switch:game -11935 ~0 -12000 strict replace force

execute if score #rg_ctf_forest_castles_mod switch.data matches 12 at @s in switch:game run particle cloud -11927 ~0.5 -11892 2 0 54 0 250 force
execute if score #rg_ctf_forest_castles_mod switch.data matches 12 at @s run clone from minecraft:overworld -11929 ~ -12000 -11924 ~ -11784 to switch:game -11929 ~0 -12000 strict replace force

execute if score #rg_ctf_forest_castles_mod switch.data matches 13 at @s in switch:game run particle cloud -11921 ~0.5 -11892 2 0 54 0 250 force
execute if score #rg_ctf_forest_castles_mod switch.data matches 13 at @s run clone from minecraft:overworld -11923 ~ -12000 -11918 ~ -11784 to switch:game -11923 ~0 -12000 strict replace force

execute if score #rg_ctf_forest_castles_mod switch.data matches 14 at @s in switch:game run particle cloud -11915 ~0.5 -11892 2 0 54 0 250 force
execute if score #rg_ctf_forest_castles_mod switch.data matches 14 at @s run clone from minecraft:overworld -11917 ~ -12000 -11912 ~ -11784 to switch:game -11917 ~0 -12000 strict replace force

execute if score #rg_ctf_forest_castles_mod switch.data matches 15 at @s in switch:game run particle cloud -11909 ~0.5 -11892 2 0 54 0 250 force
execute if score #rg_ctf_forest_castles_mod switch.data matches 15 at @s run clone from minecraft:overworld -11911 ~ -12000 -11906 ~ -11784 to switch:game -11911 ~0 -12000 strict replace force

execute if score #rg_ctf_forest_castles_mod switch.data matches 16 at @s in switch:game run particle cloud -11902 ~0.5 -11892 3 0 54 0 250 force
execute if score #rg_ctf_forest_castles_mod switch.data matches 16 at @s run clone from minecraft:overworld -11905 ~ -12000 -11899 ~ -11784 to switch:game -11905 ~0 -12000 strict replace force

scoreboard players add #rg_ctf_forest_castles_mod switch.data 1
execute if score #rg_ctf_forest_castles_mod switch.data matches 17 in switch:game run kill @e[type=item,x=-11949,y=100,z=-11892,distance=..1000]
execute if score #rg_ctf_forest_castles_mod switch.data matches 17 run scoreboard players add #rg_ctf_forest_castles_y switch.data 1
execute if score #rg_ctf_forest_castles_mod switch.data matches 17 run scoreboard players set #rg_ctf_forest_castles_mod switch.data 0

kill @s

