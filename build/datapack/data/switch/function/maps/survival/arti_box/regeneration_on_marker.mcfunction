
#> switch:maps/survival/arti_box/regeneration_on_marker
#
# @within	switch:maps/survival/arti_box/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_arti_box_y switch.data

execute if score #rg_arti_box_mod switch.data matches 0 at @s in switch:game run particle cloud 10004 ~0.5 -3977 4 0 11 0 250 force
execute if score #rg_arti_box_mod switch.data matches 0 at @s run clone from minecraft:overworld 10000 ~ -4000 10008 ~ -3953 to switch:game 10000 ~0 -4000 strict replace force

execute if score #rg_arti_box_mod switch.data matches 1 at @s in switch:game run particle cloud 10013 ~0.5 -3977 4 0 11 0 250 force
execute if score #rg_arti_box_mod switch.data matches 1 at @s run clone from minecraft:overworld 10009 ~ -4000 10018 ~ -3953 to switch:game 10009 ~0 -4000 strict replace force

execute if score #rg_arti_box_mod switch.data matches 2 at @s in switch:game run particle cloud 10023 ~0.5 -3977 4 0 11 0 250 force
execute if score #rg_arti_box_mod switch.data matches 2 at @s run clone from minecraft:overworld 10019 ~ -4000 10027 ~ -3953 to switch:game 10019 ~0 -4000 strict replace force

execute if score #rg_arti_box_mod switch.data matches 3 at @s in switch:game run particle cloud 10032 ~0.5 -3977 4 0 11 0 250 force
execute if score #rg_arti_box_mod switch.data matches 3 at @s run clone from minecraft:overworld 10028 ~ -4000 10037 ~ -3953 to switch:game 10028 ~0 -4000 strict replace force

execute if score #rg_arti_box_mod switch.data matches 4 at @s in switch:game run particle cloud 10042 ~0.5 -3977 4 0 11 0 250 force
execute if score #rg_arti_box_mod switch.data matches 4 at @s run clone from minecraft:overworld 10038 ~ -4000 10047 ~ -3953 to switch:game 10038 ~0 -4000 strict replace force

scoreboard players add #rg_arti_box_mod switch.data 1
execute if score #rg_arti_box_mod switch.data matches 5 in switch:game run kill @e[type=item,x=10023,y=100,z=-3976,distance=..1000]
execute if score #rg_arti_box_mod switch.data matches 5 run scoreboard players add #rg_arti_box_y switch.data 1
execute if score #rg_arti_box_mod switch.data matches 5 run scoreboard players set #rg_arti_box_mod switch.data 0

kill @s

