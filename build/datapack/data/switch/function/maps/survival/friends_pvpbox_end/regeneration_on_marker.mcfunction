
#> switch:maps/survival/friends_pvpbox_end/regeneration_on_marker
#
# @within	switch:maps/survival/friends_pvpbox_end/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_friends_pvpbox_end_y switch.data

execute if score #rg_friends_pvpbox_end_mod switch.data matches 0 at @s in switch:game run particle cloud 4 ~0.5 4045 4 0 22 0 250 force
execute if score #rg_friends_pvpbox_end_mod switch.data matches 0 at @s run clone from minecraft:overworld 0 ~ 4000 9 ~ 4090 to switch:game 0 ~0 4000 strict replace force

execute if score #rg_friends_pvpbox_end_mod switch.data matches 1 at @s in switch:game run particle cloud 14 ~0.5 4045 4 0 22 0 250 force
execute if score #rg_friends_pvpbox_end_mod switch.data matches 1 at @s run clone from minecraft:overworld 10 ~ 4000 19 ~ 4090 to switch:game 10 ~0 4000 strict replace force

execute if score #rg_friends_pvpbox_end_mod switch.data matches 2 at @s in switch:game run particle cloud 24 ~0.5 4045 4 0 22 0 250 force
execute if score #rg_friends_pvpbox_end_mod switch.data matches 2 at @s run clone from minecraft:overworld 20 ~ 4000 29 ~ 4090 to switch:game 20 ~0 4000 strict replace force

execute if score #rg_friends_pvpbox_end_mod switch.data matches 3 at @s in switch:game run particle cloud 34 ~0.5 4045 4 0 22 0 250 force
execute if score #rg_friends_pvpbox_end_mod switch.data matches 3 at @s run clone from minecraft:overworld 30 ~ 4000 39 ~ 4090 to switch:game 30 ~0 4000 strict replace force

execute if score #rg_friends_pvpbox_end_mod switch.data matches 4 at @s in switch:game run particle cloud 45 ~0.5 4045 5 0 22 0 250 force
execute if score #rg_friends_pvpbox_end_mod switch.data matches 4 at @s run clone from minecraft:overworld 40 ~ 4000 50 ~ 4090 to switch:game 40 ~0 4000 strict replace force

execute if score #rg_friends_pvpbox_end_mod switch.data matches 5 at @s in switch:game run particle cloud 55 ~0.5 4045 4 0 22 0 250 force
execute if score #rg_friends_pvpbox_end_mod switch.data matches 5 at @s run clone from minecraft:overworld 51 ~ 4000 60 ~ 4090 to switch:game 51 ~0 4000 strict replace force

execute if score #rg_friends_pvpbox_end_mod switch.data matches 6 at @s in switch:game run particle cloud 65 ~0.5 4045 4 0 22 0 250 force
execute if score #rg_friends_pvpbox_end_mod switch.data matches 6 at @s run clone from minecraft:overworld 61 ~ 4000 70 ~ 4090 to switch:game 61 ~0 4000 strict replace force

execute if score #rg_friends_pvpbox_end_mod switch.data matches 7 at @s in switch:game run particle cloud 75 ~0.5 4045 4 0 22 0 250 force
execute if score #rg_friends_pvpbox_end_mod switch.data matches 7 at @s run clone from minecraft:overworld 71 ~ 4000 80 ~ 4090 to switch:game 71 ~0 4000 strict replace force

execute if score #rg_friends_pvpbox_end_mod switch.data matches 8 at @s in switch:game run particle cloud 86 ~0.5 4045 5 0 22 0 250 force
execute if score #rg_friends_pvpbox_end_mod switch.data matches 8 at @s run clone from minecraft:overworld 81 ~ 4000 91 ~ 4090 to switch:game 81 ~0 4000 strict replace force

scoreboard players add #rg_friends_pvpbox_end_mod switch.data 1
execute if score #rg_friends_pvpbox_end_mod switch.data matches 9 in switch:game run kill @e[type=item,x=45,y=100,z=4045,distance=..1000]
execute if score #rg_friends_pvpbox_end_mod switch.data matches 9 run scoreboard players add #rg_friends_pvpbox_end_y switch.data 1
execute if score #rg_friends_pvpbox_end_mod switch.data matches 9 run scoreboard players set #rg_friends_pvpbox_end_mod switch.data 0

kill @s

