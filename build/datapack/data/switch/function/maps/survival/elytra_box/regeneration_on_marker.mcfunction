
#> switch:maps/survival/elytra_box/regeneration_on_marker
#
# @within	switch:maps/survival/elytra_box/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_elytra_box_y switch.data

execute if score #rg_elytra_box_mod switch.data matches 0 at @s in switch:game run particle cloud 2002 ~0.5 -3921 2 0 39 0 250 force
execute if score #rg_elytra_box_mod switch.data matches 0 at @s run clone from minecraft:overworld 2000 ~ -4000 2005 ~ -3841 to switch:game 2000 ~0 -4000 strict replace force

execute if score #rg_elytra_box_mod switch.data matches 1 at @s in switch:game run particle cloud 2008 ~0.5 -3921 2 0 39 0 250 force
execute if score #rg_elytra_box_mod switch.data matches 1 at @s run clone from minecraft:overworld 2006 ~ -4000 2011 ~ -3841 to switch:game 2006 ~0 -4000 strict replace force

execute if score #rg_elytra_box_mod switch.data matches 2 at @s in switch:game run particle cloud 2015 ~0.5 -3921 3 0 39 0 250 force
execute if score #rg_elytra_box_mod switch.data matches 2 at @s run clone from minecraft:overworld 2012 ~ -4000 2018 ~ -3841 to switch:game 2012 ~0 -4000 strict replace force

execute if score #rg_elytra_box_mod switch.data matches 3 at @s in switch:game run particle cloud 2021 ~0.5 -3921 2 0 39 0 250 force
execute if score #rg_elytra_box_mod switch.data matches 3 at @s run clone from minecraft:overworld 2019 ~ -4000 2024 ~ -3841 to switch:game 2019 ~0 -4000 strict replace force

execute if score #rg_elytra_box_mod switch.data matches 4 at @s in switch:game run particle cloud 2027 ~0.5 -3921 2 0 39 0 250 force
execute if score #rg_elytra_box_mod switch.data matches 4 at @s run clone from minecraft:overworld 2025 ~ -4000 2030 ~ -3841 to switch:game 2025 ~0 -4000 strict replace force

execute if score #rg_elytra_box_mod switch.data matches 5 at @s in switch:game run particle cloud 2033 ~0.5 -3921 2 0 39 0 250 force
execute if score #rg_elytra_box_mod switch.data matches 5 at @s run clone from minecraft:overworld 2031 ~ -4000 2036 ~ -3841 to switch:game 2031 ~0 -4000 strict replace force

execute if score #rg_elytra_box_mod switch.data matches 6 at @s in switch:game run particle cloud 2039 ~0.5 -3921 2 0 39 0 250 force
execute if score #rg_elytra_box_mod switch.data matches 6 at @s run clone from minecraft:overworld 2037 ~ -4000 2042 ~ -3841 to switch:game 2037 ~0 -4000 strict replace force

execute if score #rg_elytra_box_mod switch.data matches 7 at @s in switch:game run particle cloud 2046 ~0.5 -3921 3 0 39 0 250 force
execute if score #rg_elytra_box_mod switch.data matches 7 at @s run clone from minecraft:overworld 2043 ~ -4000 2049 ~ -3841 to switch:game 2043 ~0 -4000 strict replace force

execute if score #rg_elytra_box_mod switch.data matches 8 at @s in switch:game run particle cloud 2052 ~0.5 -3921 2 0 39 0 250 force
execute if score #rg_elytra_box_mod switch.data matches 8 at @s run clone from minecraft:overworld 2050 ~ -4000 2055 ~ -3841 to switch:game 2050 ~0 -4000 strict replace force

execute if score #rg_elytra_box_mod switch.data matches 9 at @s in switch:game run particle cloud 2059 ~0.5 -3921 3 0 39 0 250 force
execute if score #rg_elytra_box_mod switch.data matches 9 at @s run clone from minecraft:overworld 2056 ~ -4000 2062 ~ -3841 to switch:game 2056 ~0 -4000 strict replace force

scoreboard players add #rg_elytra_box_mod switch.data 1
execute if score #rg_elytra_box_mod switch.data matches 10 in switch:game run kill @e[type=item,x=2031,y=100,z=-3920,distance=..1000]
execute if score #rg_elytra_box_mod switch.data matches 10 run scoreboard players add #rg_elytra_box_y switch.data 1
execute if score #rg_elytra_box_mod switch.data matches 10 run scoreboard players set #rg_elytra_box_mod switch.data 0

kill @s

