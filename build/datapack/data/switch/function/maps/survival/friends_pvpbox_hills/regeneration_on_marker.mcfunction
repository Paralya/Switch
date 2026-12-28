
#> switch:maps/survival/friends_pvpbox_hills/regeneration_on_marker
#
# @within	switch:maps/survival/friends_pvpbox_hills/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_friends_pvpbox_hills_y switch.data

execute if score #rg_friends_pvpbox_hills_mod switch.data matches 0 at @s in switch:game run particle cloud 2004 ~0.5 4045 4 0 22 0 250 force
execute if score #rg_friends_pvpbox_hills_mod switch.data matches 0 at @s run clone from minecraft:overworld 2000 ~ 4000 2009 ~ 4090 to switch:game 2000 ~0 4000 strict replace force

execute if score #rg_friends_pvpbox_hills_mod switch.data matches 1 at @s in switch:game run particle cloud 2014 ~0.5 4045 4 0 22 0 250 force
execute if score #rg_friends_pvpbox_hills_mod switch.data matches 1 at @s run clone from minecraft:overworld 2010 ~ 4000 2019 ~ 4090 to switch:game 2010 ~0 4000 strict replace force

execute if score #rg_friends_pvpbox_hills_mod switch.data matches 2 at @s in switch:game run particle cloud 2024 ~0.5 4045 4 0 22 0 250 force
execute if score #rg_friends_pvpbox_hills_mod switch.data matches 2 at @s run clone from minecraft:overworld 2020 ~ 4000 2029 ~ 4090 to switch:game 2020 ~0 4000 strict replace force

execute if score #rg_friends_pvpbox_hills_mod switch.data matches 3 at @s in switch:game run particle cloud 2034 ~0.5 4045 4 0 22 0 250 force
execute if score #rg_friends_pvpbox_hills_mod switch.data matches 3 at @s run clone from minecraft:overworld 2030 ~ 4000 2039 ~ 4090 to switch:game 2030 ~0 4000 strict replace force

execute if score #rg_friends_pvpbox_hills_mod switch.data matches 4 at @s in switch:game run particle cloud 2044 ~0.5 4045 4 0 22 0 250 force
execute if score #rg_friends_pvpbox_hills_mod switch.data matches 4 at @s run clone from minecraft:overworld 2040 ~ 4000 2049 ~ 4090 to switch:game 2040 ~0 4000 strict replace force

execute if score #rg_friends_pvpbox_hills_mod switch.data matches 5 at @s in switch:game run particle cloud 2054 ~0.5 4045 4 0 22 0 250 force
execute if score #rg_friends_pvpbox_hills_mod switch.data matches 5 at @s run clone from minecraft:overworld 2050 ~ 4000 2059 ~ 4090 to switch:game 2050 ~0 4000 strict replace force

execute if score #rg_friends_pvpbox_hills_mod switch.data matches 6 at @s in switch:game run particle cloud 2064 ~0.5 4045 4 0 22 0 250 force
execute if score #rg_friends_pvpbox_hills_mod switch.data matches 6 at @s run clone from minecraft:overworld 2060 ~ 4000 2069 ~ 4090 to switch:game 2060 ~0 4000 strict replace force

execute if score #rg_friends_pvpbox_hills_mod switch.data matches 7 at @s in switch:game run particle cloud 2074 ~0.5 4045 4 0 22 0 250 force
execute if score #rg_friends_pvpbox_hills_mod switch.data matches 7 at @s run clone from minecraft:overworld 2070 ~ 4000 2079 ~ 4090 to switch:game 2070 ~0 4000 strict replace force

execute if score #rg_friends_pvpbox_hills_mod switch.data matches 8 at @s in switch:game run particle cloud 2085 ~0.5 4045 5 0 22 0 250 force
execute if score #rg_friends_pvpbox_hills_mod switch.data matches 8 at @s run clone from minecraft:overworld 2080 ~ 4000 2090 ~ 4090 to switch:game 2080 ~0 4000 strict replace force

scoreboard players add #rg_friends_pvpbox_hills_mod switch.data 1
execute if score #rg_friends_pvpbox_hills_mod switch.data matches 9 in switch:game run kill @e[type=item,x=2045,y=100,z=4045,distance=..1000]
execute if score #rg_friends_pvpbox_hills_mod switch.data matches 9 run scoreboard players add #rg_friends_pvpbox_hills_y switch.data 1
execute if score #rg_friends_pvpbox_hills_mod switch.data matches 9 run scoreboard players set #rg_friends_pvpbox_hills_mod switch.data 0

kill @s

