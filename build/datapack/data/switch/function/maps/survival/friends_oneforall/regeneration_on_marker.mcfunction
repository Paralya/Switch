
#> switch:maps/survival/friends_oneforall/regeneration_on_marker
#
# @within	switch:maps/survival/friends_oneforall/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_friends_oneforall_y switch.data

execute if score #rg_friends_oneforall_mod switch.data matches 0 at @s in switch:game run particle cloud 4004 ~0.5 -1976 4 0 12 0 250 force
execute if score #rg_friends_oneforall_mod switch.data matches 0 at @s run clone from minecraft:overworld 4000 ~ -2000 4009 ~ -1952 to switch:game 4000 ~0 -2000 strict replace force

execute if score #rg_friends_oneforall_mod switch.data matches 1 at @s in switch:game run particle cloud 4014 ~0.5 -1976 4 0 12 0 250 force
execute if score #rg_friends_oneforall_mod switch.data matches 1 at @s run clone from minecraft:overworld 4010 ~ -2000 4018 ~ -1952 to switch:game 4010 ~0 -2000 strict replace force

execute if score #rg_friends_oneforall_mod switch.data matches 2 at @s in switch:game run particle cloud 4023 ~0.5 -1976 4 0 12 0 250 force
execute if score #rg_friends_oneforall_mod switch.data matches 2 at @s run clone from minecraft:overworld 4019 ~ -2000 4028 ~ -1952 to switch:game 4019 ~0 -2000 strict replace force

execute if score #rg_friends_oneforall_mod switch.data matches 3 at @s in switch:game run particle cloud 4033 ~0.5 -1976 4 0 12 0 250 force
execute if score #rg_friends_oneforall_mod switch.data matches 3 at @s run clone from minecraft:overworld 4029 ~ -2000 4037 ~ -1952 to switch:game 4029 ~0 -2000 strict replace force

execute if score #rg_friends_oneforall_mod switch.data matches 4 at @s in switch:game run particle cloud 4043 ~0.5 -1976 5 0 12 0 250 force
execute if score #rg_friends_oneforall_mod switch.data matches 4 at @s run clone from minecraft:overworld 4038 ~ -2000 4048 ~ -1952 to switch:game 4038 ~0 -2000 strict replace force

scoreboard players add #rg_friends_oneforall_mod switch.data 1
execute if score #rg_friends_oneforall_mod switch.data matches 5 in switch:game run kill @e[type=item,x=4024,y=100,z=-1976,distance=..1000]
execute if score #rg_friends_oneforall_mod switch.data matches 5 run scoreboard players add #rg_friends_oneforall_y switch.data 1
execute if score #rg_friends_oneforall_mod switch.data matches 5 run scoreboard players set #rg_friends_oneforall_mod switch.data 0

kill @s

