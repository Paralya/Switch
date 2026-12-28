
#> switch:maps/survival/friends_cube_lobby/regeneration_on_marker
#
# @within	switch:maps/survival/friends_cube_lobby/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_friends_cube_lobby_y switch.data

execute if score #rg_friends_cube_lobby_mod switch.data matches 0 at @s in switch:game run particle cloud -3996 ~0.5 4040 4 0 20 0 250 force
execute if score #rg_friends_cube_lobby_mod switch.data matches 0 at @s run clone from minecraft:overworld -4000 ~ 4000 -3991 ~ 4080 to switch:game -4000 ~0 4000 strict replace force

execute if score #rg_friends_cube_lobby_mod switch.data matches 1 at @s in switch:game run particle cloud -3986 ~0.5 4040 4 0 20 0 250 force
execute if score #rg_friends_cube_lobby_mod switch.data matches 1 at @s run clone from minecraft:overworld -3990 ~ 4000 -3981 ~ 4080 to switch:game -3990 ~0 4000 strict replace force

execute if score #rg_friends_cube_lobby_mod switch.data matches 2 at @s in switch:game run particle cloud -3976 ~0.5 4040 4 0 20 0 250 force
execute if score #rg_friends_cube_lobby_mod switch.data matches 2 at @s run clone from minecraft:overworld -3980 ~ 4000 -3971 ~ 4080 to switch:game -3980 ~0 4000 strict replace force

execute if score #rg_friends_cube_lobby_mod switch.data matches 3 at @s in switch:game run particle cloud -3966 ~0.5 4040 4 0 20 0 250 force
execute if score #rg_friends_cube_lobby_mod switch.data matches 3 at @s run clone from minecraft:overworld -3970 ~ 4000 -3961 ~ 4080 to switch:game -3970 ~0 4000 strict replace force

execute if score #rg_friends_cube_lobby_mod switch.data matches 4 at @s in switch:game run particle cloud -3956 ~0.5 4040 4 0 20 0 250 force
execute if score #rg_friends_cube_lobby_mod switch.data matches 4 at @s run clone from minecraft:overworld -3960 ~ 4000 -3951 ~ 4080 to switch:game -3960 ~0 4000 strict replace force

execute if score #rg_friends_cube_lobby_mod switch.data matches 5 at @s in switch:game run particle cloud -3946 ~0.5 4040 4 0 20 0 250 force
execute if score #rg_friends_cube_lobby_mod switch.data matches 5 at @s run clone from minecraft:overworld -3950 ~ 4000 -3941 ~ 4080 to switch:game -3950 ~0 4000 strict replace force

execute if score #rg_friends_cube_lobby_mod switch.data matches 6 at @s in switch:game run particle cloud -3936 ~0.5 4040 4 0 20 0 250 force
execute if score #rg_friends_cube_lobby_mod switch.data matches 6 at @s run clone from minecraft:overworld -3940 ~ 4000 -3931 ~ 4080 to switch:game -3940 ~0 4000 strict replace force

execute if score #rg_friends_cube_lobby_mod switch.data matches 7 at @s in switch:game run particle cloud -3925 ~0.5 4040 5 0 20 0 250 force
execute if score #rg_friends_cube_lobby_mod switch.data matches 7 at @s run clone from minecraft:overworld -3930 ~ 4000 -3920 ~ 4080 to switch:game -3930 ~0 4000 strict replace force

scoreboard players add #rg_friends_cube_lobby_mod switch.data 1
execute if score #rg_friends_cube_lobby_mod switch.data matches 8 in switch:game run kill @e[type=item,x=-3960,y=100,z=4040,distance=..1000]
execute if score #rg_friends_cube_lobby_mod switch.data matches 8 run scoreboard players add #rg_friends_cube_lobby_y switch.data 1
execute if score #rg_friends_cube_lobby_mod switch.data matches 8 run scoreboard players set #rg_friends_cube_lobby_mod switch.data 0

kill @s

