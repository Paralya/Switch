
#> switch:maps/survival/paralya_uhc_lobbies/regeneration_on_marker
#
# @within	switch:maps/survival/paralya_uhc_lobbies/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_paralya_uhc_lobbies_y switch.data

execute if score #rg_paralya_uhc_lobbies_mod switch.data matches 0 at @s in switch:game run particle cloud -9996 ~0.5 -3955 4 0 22 0 250 force
execute if score #rg_paralya_uhc_lobbies_mod switch.data matches 0 at @s run clone from minecraft:overworld -10000 ~ -4000 -9991 ~ -3910 to switch:game -10000 ~0 -4000 strict replace force

execute if score #rg_paralya_uhc_lobbies_mod switch.data matches 1 at @s in switch:game run particle cloud -9986 ~0.5 -3955 4 0 22 0 250 force
execute if score #rg_paralya_uhc_lobbies_mod switch.data matches 1 at @s run clone from minecraft:overworld -9990 ~ -4000 -9981 ~ -3910 to switch:game -9990 ~0 -4000 strict replace force

execute if score #rg_paralya_uhc_lobbies_mod switch.data matches 2 at @s in switch:game run particle cloud -9976 ~0.5 -3955 4 0 22 0 250 force
execute if score #rg_paralya_uhc_lobbies_mod switch.data matches 2 at @s run clone from minecraft:overworld -9980 ~ -4000 -9971 ~ -3910 to switch:game -9980 ~0 -4000 strict replace force

execute if score #rg_paralya_uhc_lobbies_mod switch.data matches 3 at @s in switch:game run particle cloud -9966 ~0.5 -3955 4 0 22 0 250 force
execute if score #rg_paralya_uhc_lobbies_mod switch.data matches 3 at @s run clone from minecraft:overworld -9970 ~ -4000 -9961 ~ -3910 to switch:game -9970 ~0 -4000 strict replace force

execute if score #rg_paralya_uhc_lobbies_mod switch.data matches 4 at @s in switch:game run particle cloud -9956 ~0.5 -3955 4 0 22 0 250 force
execute if score #rg_paralya_uhc_lobbies_mod switch.data matches 4 at @s run clone from minecraft:overworld -9960 ~ -4000 -9951 ~ -3910 to switch:game -9960 ~0 -4000 strict replace force

execute if score #rg_paralya_uhc_lobbies_mod switch.data matches 5 at @s in switch:game run particle cloud -9946 ~0.5 -3955 4 0 22 0 250 force
execute if score #rg_paralya_uhc_lobbies_mod switch.data matches 5 at @s run clone from minecraft:overworld -9950 ~ -4000 -9941 ~ -3910 to switch:game -9950 ~0 -4000 strict replace force

execute if score #rg_paralya_uhc_lobbies_mod switch.data matches 6 at @s in switch:game run particle cloud -9936 ~0.5 -3955 4 0 22 0 250 force
execute if score #rg_paralya_uhc_lobbies_mod switch.data matches 6 at @s run clone from minecraft:overworld -9940 ~ -4000 -9931 ~ -3910 to switch:game -9940 ~0 -4000 strict replace force

execute if score #rg_paralya_uhc_lobbies_mod switch.data matches 7 at @s in switch:game run particle cloud -9926 ~0.5 -3955 4 0 22 0 250 force
execute if score #rg_paralya_uhc_lobbies_mod switch.data matches 7 at @s run clone from minecraft:overworld -9930 ~ -4000 -9921 ~ -3910 to switch:game -9930 ~0 -4000 strict replace force

execute if score #rg_paralya_uhc_lobbies_mod switch.data matches 8 at @s in switch:game run particle cloud -9915 ~0.5 -3955 5 0 22 0 250 force
execute if score #rg_paralya_uhc_lobbies_mod switch.data matches 8 at @s run clone from minecraft:overworld -9920 ~ -4000 -9910 ~ -3910 to switch:game -9920 ~0 -4000 strict replace force

scoreboard players add #rg_paralya_uhc_lobbies_mod switch.data 1
execute if score #rg_paralya_uhc_lobbies_mod switch.data matches 9 in switch:game run kill @e[type=item,x=-9955,y=100,z=-3955,distance=..1000]
execute if score #rg_paralya_uhc_lobbies_mod switch.data matches 9 run scoreboard players add #rg_paralya_uhc_lobbies_y switch.data 1
execute if score #rg_paralya_uhc_lobbies_mod switch.data matches 9 run scoreboard players set #rg_paralya_uhc_lobbies_mod switch.data 0

kill @s

