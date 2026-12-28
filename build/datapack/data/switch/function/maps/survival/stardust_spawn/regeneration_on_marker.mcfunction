
#> switch:maps/survival/stardust_spawn/regeneration_on_marker
#
# @within	switch:maps/survival/stardust_spawn/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_stardust_spawn_y switch.data

execute if score #rg_stardust_spawn_mod switch.data matches 0 at @s in switch:game run particle cloud -9996 ~0.5 -9940 4 0 30 0 250 force
execute if score #rg_stardust_spawn_mod switch.data matches 0 at @s run clone from minecraft:overworld -10000 ~ -10000 -9992 ~ -9880 to switch:game -10000 ~0 -10000 strict replace force

execute if score #rg_stardust_spawn_mod switch.data matches 1 at @s in switch:game run particle cloud -9987 ~0.5 -9940 4 0 30 0 250 force
execute if score #rg_stardust_spawn_mod switch.data matches 1 at @s run clone from minecraft:overworld -9991 ~ -10000 -9983 ~ -9880 to switch:game -9991 ~0 -10000 strict replace force

execute if score #rg_stardust_spawn_mod switch.data matches 2 at @s in switch:game run particle cloud -9978 ~0.5 -9940 4 0 30 0 250 force
execute if score #rg_stardust_spawn_mod switch.data matches 2 at @s run clone from minecraft:overworld -9982 ~ -10000 -9973 ~ -9880 to switch:game -9982 ~0 -10000 strict replace force

execute if score #rg_stardust_spawn_mod switch.data matches 3 at @s in switch:game run particle cloud -9968 ~0.5 -9940 4 0 30 0 250 force
execute if score #rg_stardust_spawn_mod switch.data matches 3 at @s run clone from minecraft:overworld -9972 ~ -10000 -9964 ~ -9880 to switch:game -9972 ~0 -10000 strict replace force

execute if score #rg_stardust_spawn_mod switch.data matches 4 at @s in switch:game run particle cloud -9959 ~0.5 -9940 4 0 30 0 250 force
execute if score #rg_stardust_spawn_mod switch.data matches 4 at @s run clone from minecraft:overworld -9963 ~ -10000 -9955 ~ -9880 to switch:game -9963 ~0 -10000 strict replace force

execute if score #rg_stardust_spawn_mod switch.data matches 5 at @s in switch:game run particle cloud -9950 ~0.5 -9940 4 0 30 0 250 force
execute if score #rg_stardust_spawn_mod switch.data matches 5 at @s run clone from minecraft:overworld -9954 ~ -10000 -9946 ~ -9880 to switch:game -9954 ~0 -10000 strict replace force

execute if score #rg_stardust_spawn_mod switch.data matches 6 at @s in switch:game run particle cloud -9941 ~0.5 -9940 4 0 30 0 250 force
execute if score #rg_stardust_spawn_mod switch.data matches 6 at @s run clone from minecraft:overworld -9945 ~ -10000 -9936 ~ -9880 to switch:game -9945 ~0 -10000 strict replace force

execute if score #rg_stardust_spawn_mod switch.data matches 7 at @s in switch:game run particle cloud -9931 ~0.5 -9940 4 0 30 0 250 force
execute if score #rg_stardust_spawn_mod switch.data matches 7 at @s run clone from minecraft:overworld -9935 ~ -10000 -9927 ~ -9880 to switch:game -9935 ~0 -10000 strict replace force

execute if score #rg_stardust_spawn_mod switch.data matches 8 at @s in switch:game run particle cloud -9922 ~0.5 -9940 4 0 30 0 250 force
execute if score #rg_stardust_spawn_mod switch.data matches 8 at @s run clone from minecraft:overworld -9926 ~ -10000 -9918 ~ -9880 to switch:game -9926 ~0 -10000 strict replace force

execute if score #rg_stardust_spawn_mod switch.data matches 9 at @s in switch:game run particle cloud -9913 ~0.5 -9940 4 0 30 0 250 force
execute if score #rg_stardust_spawn_mod switch.data matches 9 at @s run clone from minecraft:overworld -9917 ~ -10000 -9909 ~ -9880 to switch:game -9917 ~0 -10000 strict replace force

execute if score #rg_stardust_spawn_mod switch.data matches 10 at @s in switch:game run particle cloud -9904 ~0.5 -9940 4 0 30 0 250 force
execute if score #rg_stardust_spawn_mod switch.data matches 10 at @s run clone from minecraft:overworld -9908 ~ -10000 -9899 ~ -9880 to switch:game -9908 ~0 -10000 strict replace force

execute if score #rg_stardust_spawn_mod switch.data matches 11 at @s in switch:game run particle cloud -9894 ~0.5 -9940 4 0 30 0 250 force
execute if score #rg_stardust_spawn_mod switch.data matches 11 at @s run clone from minecraft:overworld -9898 ~ -10000 -9890 ~ -9880 to switch:game -9898 ~0 -10000 strict replace force

execute if score #rg_stardust_spawn_mod switch.data matches 12 at @s in switch:game run particle cloud -9885 ~0.5 -9940 4 0 30 0 250 force
execute if score #rg_stardust_spawn_mod switch.data matches 12 at @s run clone from minecraft:overworld -9889 ~ -10000 -9880 ~ -9880 to switch:game -9889 ~0 -10000 strict replace force

scoreboard players add #rg_stardust_spawn_mod switch.data 1
execute if score #rg_stardust_spawn_mod switch.data matches 13 in switch:game run kill @e[type=item,x=-9940,y=100,z=-9940,distance=..1000]
execute if score #rg_stardust_spawn_mod switch.data matches 13 run scoreboard players add #rg_stardust_spawn_y switch.data 1
execute if score #rg_stardust_spawn_mod switch.data matches 13 run scoreboard players set #rg_stardust_spawn_mod switch.data 0

kill @s

