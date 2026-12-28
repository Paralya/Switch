
#> switch:maps/survival/lightium_spawn/regeneration_on_marker
#
# @within	switch:maps/survival/lightium_spawn/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_lightium_spawn_y switch.data

execute if score #rg_lightium_spawn_mod switch.data matches 0 at @s in switch:game run particle cloud -9996 ~0.5 -1936 4 0 32 0 250 force
execute if score #rg_lightium_spawn_mod switch.data matches 0 at @s run clone from minecraft:overworld -10000 ~ -2000 -9992 ~ -1871 to switch:game -10000 ~0 -2000 strict replace force

execute if score #rg_lightium_spawn_mod switch.data matches 1 at @s in switch:game run particle cloud -9987 ~0.5 -1936 4 0 32 0 250 force
execute if score #rg_lightium_spawn_mod switch.data matches 1 at @s run clone from minecraft:overworld -9991 ~ -2000 -9983 ~ -1871 to switch:game -9991 ~0 -2000 strict replace force

execute if score #rg_lightium_spawn_mod switch.data matches 2 at @s in switch:game run particle cloud -9978 ~0.5 -1936 4 0 32 0 250 force
execute if score #rg_lightium_spawn_mod switch.data matches 2 at @s run clone from minecraft:overworld -9982 ~ -2000 -9973 ~ -1871 to switch:game -9982 ~0 -2000 strict replace force

execute if score #rg_lightium_spawn_mod switch.data matches 3 at @s in switch:game run particle cloud -9968 ~0.5 -1936 4 0 32 0 250 force
execute if score #rg_lightium_spawn_mod switch.data matches 3 at @s run clone from minecraft:overworld -9972 ~ -2000 -9964 ~ -1871 to switch:game -9972 ~0 -2000 strict replace force

execute if score #rg_lightium_spawn_mod switch.data matches 4 at @s in switch:game run particle cloud -9959 ~0.5 -1936 4 0 32 0 250 force
execute if score #rg_lightium_spawn_mod switch.data matches 4 at @s run clone from minecraft:overworld -9963 ~ -2000 -9955 ~ -1871 to switch:game -9963 ~0 -2000 strict replace force

execute if score #rg_lightium_spawn_mod switch.data matches 5 at @s in switch:game run particle cloud -9950 ~0.5 -1936 4 0 32 0 250 force
execute if score #rg_lightium_spawn_mod switch.data matches 5 at @s run clone from minecraft:overworld -9954 ~ -2000 -9946 ~ -1871 to switch:game -9954 ~0 -2000 strict replace force

execute if score #rg_lightium_spawn_mod switch.data matches 6 at @s in switch:game run particle cloud -9941 ~0.5 -1936 4 0 32 0 250 force
execute if score #rg_lightium_spawn_mod switch.data matches 6 at @s run clone from minecraft:overworld -9945 ~ -2000 -9937 ~ -1871 to switch:game -9945 ~0 -2000 strict replace force

execute if score #rg_lightium_spawn_mod switch.data matches 7 at @s in switch:game run particle cloud -9932 ~0.5 -1936 4 0 32 0 250 force
execute if score #rg_lightium_spawn_mod switch.data matches 7 at @s run clone from minecraft:overworld -9936 ~ -2000 -9927 ~ -1871 to switch:game -9936 ~0 -2000 strict replace force

execute if score #rg_lightium_spawn_mod switch.data matches 8 at @s in switch:game run particle cloud -9922 ~0.5 -1936 4 0 32 0 250 force
execute if score #rg_lightium_spawn_mod switch.data matches 8 at @s run clone from minecraft:overworld -9926 ~ -2000 -9918 ~ -1871 to switch:game -9926 ~0 -2000 strict replace force

execute if score #rg_lightium_spawn_mod switch.data matches 9 at @s in switch:game run particle cloud -9913 ~0.5 -1936 4 0 32 0 250 force
execute if score #rg_lightium_spawn_mod switch.data matches 9 at @s run clone from minecraft:overworld -9917 ~ -2000 -9909 ~ -1871 to switch:game -9917 ~0 -2000 strict replace force

execute if score #rg_lightium_spawn_mod switch.data matches 10 at @s in switch:game run particle cloud -9904 ~0.5 -1936 4 0 32 0 250 force
execute if score #rg_lightium_spawn_mod switch.data matches 10 at @s run clone from minecraft:overworld -9908 ~ -2000 -9900 ~ -1871 to switch:game -9908 ~0 -2000 strict replace force

execute if score #rg_lightium_spawn_mod switch.data matches 11 at @s in switch:game run particle cloud -9895 ~0.5 -1936 4 0 32 0 250 force
execute if score #rg_lightium_spawn_mod switch.data matches 11 at @s run clone from minecraft:overworld -9899 ~ -2000 -9890 ~ -1871 to switch:game -9899 ~0 -2000 strict replace force

execute if score #rg_lightium_spawn_mod switch.data matches 12 at @s in switch:game run particle cloud -9885 ~0.5 -1936 4 0 32 0 250 force
execute if score #rg_lightium_spawn_mod switch.data matches 12 at @s run clone from minecraft:overworld -9889 ~ -2000 -9881 ~ -1871 to switch:game -9889 ~0 -2000 strict replace force

execute if score #rg_lightium_spawn_mod switch.data matches 13 at @s in switch:game run particle cloud -9876 ~0.5 -1936 4 0 32 0 250 force
execute if score #rg_lightium_spawn_mod switch.data matches 13 at @s run clone from minecraft:overworld -9880 ~ -2000 -9871 ~ -1871 to switch:game -9880 ~0 -2000 strict replace force

scoreboard players add #rg_lightium_spawn_mod switch.data 1
execute if score #rg_lightium_spawn_mod switch.data matches 14 in switch:game run kill @e[type=item,x=-9935,y=100,z=-1935,distance=..1000]
execute if score #rg_lightium_spawn_mod switch.data matches 14 run scoreboard players add #rg_lightium_spawn_y switch.data 1
execute if score #rg_lightium_spawn_mod switch.data matches 14 run scoreboard players set #rg_lightium_spawn_mod switch.data 0

kill @s

