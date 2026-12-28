
#> switch:maps/survival/sheepwars_dirigeables/regeneration_on_marker
#
# @within	switch:maps/survival/sheepwars_dirigeables/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_sheepwars_dirigeables_y switch.data

execute if score #rg_sheepwars_dirigeables_mod switch.data matches 0 at @s in switch:game run particle cloud -9995 ~0.5 -7949 5 0 25 0 250 force
execute if score #rg_sheepwars_dirigeables_mod switch.data matches 0 at @s run clone from minecraft:overworld -10000 ~ -8000 -9990 ~ -7897 to switch:game -10000 ~0 -8000 strict replace force

execute if score #rg_sheepwars_dirigeables_mod switch.data matches 1 at @s in switch:game run particle cloud -9985 ~0.5 -7949 4 0 25 0 250 force
execute if score #rg_sheepwars_dirigeables_mod switch.data matches 1 at @s run clone from minecraft:overworld -9989 ~ -8000 -9980 ~ -7897 to switch:game -9989 ~0 -8000 strict replace force

execute if score #rg_sheepwars_dirigeables_mod switch.data matches 2 at @s in switch:game run particle cloud -9974 ~0.5 -7949 5 0 25 0 250 force
execute if score #rg_sheepwars_dirigeables_mod switch.data matches 2 at @s run clone from minecraft:overworld -9979 ~ -8000 -9969 ~ -7897 to switch:game -9979 ~0 -8000 strict replace force

execute if score #rg_sheepwars_dirigeables_mod switch.data matches 3 at @s in switch:game run particle cloud -9963 ~0.5 -7949 5 0 25 0 250 force
execute if score #rg_sheepwars_dirigeables_mod switch.data matches 3 at @s run clone from minecraft:overworld -9968 ~ -8000 -9958 ~ -7897 to switch:game -9968 ~0 -8000 strict replace force

execute if score #rg_sheepwars_dirigeables_mod switch.data matches 4 at @s in switch:game run particle cloud -9952 ~0.5 -7949 5 0 25 0 250 force
execute if score #rg_sheepwars_dirigeables_mod switch.data matches 4 at @s run clone from minecraft:overworld -9957 ~ -8000 -9947 ~ -7897 to switch:game -9957 ~0 -8000 strict replace force

execute if score #rg_sheepwars_dirigeables_mod switch.data matches 5 at @s in switch:game run particle cloud -9942 ~0.5 -7949 4 0 25 0 250 force
execute if score #rg_sheepwars_dirigeables_mod switch.data matches 5 at @s run clone from minecraft:overworld -9946 ~ -8000 -9937 ~ -7897 to switch:game -9946 ~0 -8000 strict replace force

execute if score #rg_sheepwars_dirigeables_mod switch.data matches 6 at @s in switch:game run particle cloud -9931 ~0.5 -7949 5 0 25 0 250 force
execute if score #rg_sheepwars_dirigeables_mod switch.data matches 6 at @s run clone from minecraft:overworld -9936 ~ -8000 -9926 ~ -7897 to switch:game -9936 ~0 -8000 strict replace force

execute if score #rg_sheepwars_dirigeables_mod switch.data matches 7 at @s in switch:game run particle cloud -9920 ~0.5 -7949 5 0 25 0 250 force
execute if score #rg_sheepwars_dirigeables_mod switch.data matches 7 at @s run clone from minecraft:overworld -9925 ~ -8000 -9915 ~ -7897 to switch:game -9925 ~0 -8000 strict replace force

execute if score #rg_sheepwars_dirigeables_mod switch.data matches 8 at @s in switch:game run particle cloud -9910 ~0.5 -7949 4 0 25 0 250 force
execute if score #rg_sheepwars_dirigeables_mod switch.data matches 8 at @s run clone from minecraft:overworld -9914 ~ -8000 -9905 ~ -7897 to switch:game -9914 ~0 -8000 strict replace force

execute if score #rg_sheepwars_dirigeables_mod switch.data matches 9 at @s in switch:game run particle cloud -9899 ~0.5 -7949 5 0 25 0 250 force
execute if score #rg_sheepwars_dirigeables_mod switch.data matches 9 at @s run clone from minecraft:overworld -9904 ~ -8000 -9893 ~ -7897 to switch:game -9904 ~0 -8000 strict replace force

scoreboard players add #rg_sheepwars_dirigeables_mod switch.data 1
execute if score #rg_sheepwars_dirigeables_mod switch.data matches 10 in switch:game run kill @e[type=item,x=-9946,y=100,z=-7948,distance=..1000]
execute if score #rg_sheepwars_dirigeables_mod switch.data matches 10 run scoreboard players add #rg_sheepwars_dirigeables_y switch.data 1
execute if score #rg_sheepwars_dirigeables_mod switch.data matches 10 run scoreboard players set #rg_sheepwars_dirigeables_mod switch.data 0

kill @s

