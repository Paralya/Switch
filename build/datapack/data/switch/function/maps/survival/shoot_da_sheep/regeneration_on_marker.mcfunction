
#> switch:maps/survival/shoot_da_sheep/regeneration_on_marker
#
# @within	switch:maps/survival/shoot_da_sheep/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_shoot_da_sheep_y switch.data

execute if score #rg_shoot_da_sheep_mod switch.data matches 0 at @s in switch:game run particle cloud 10003 ~0.5 6020 3 0 10 0 250 force
execute if score #rg_shoot_da_sheep_mod switch.data matches 0 at @s run clone from minecraft:overworld 10000 ~ 6000 10007 ~ 6040 to switch:game 10000 ~0 6000 strict replace force

execute if score #rg_shoot_da_sheep_mod switch.data matches 1 at @s in switch:game run particle cloud 10011 ~0.5 6020 3 0 10 0 250 force
execute if score #rg_shoot_da_sheep_mod switch.data matches 1 at @s run clone from minecraft:overworld 10008 ~ 6000 10015 ~ 6040 to switch:game 10008 ~0 6000 strict replace force

execute if score #rg_shoot_da_sheep_mod switch.data matches 2 at @s in switch:game run particle cloud 10019 ~0.5 6020 3 0 10 0 250 force
execute if score #rg_shoot_da_sheep_mod switch.data matches 2 at @s run clone from minecraft:overworld 10016 ~ 6000 10023 ~ 6040 to switch:game 10016 ~0 6000 strict replace force

execute if score #rg_shoot_da_sheep_mod switch.data matches 3 at @s in switch:game run particle cloud 10027 ~0.5 6020 3 0 10 0 250 force
execute if score #rg_shoot_da_sheep_mod switch.data matches 3 at @s run clone from minecraft:overworld 10024 ~ 6000 10031 ~ 6040 to switch:game 10024 ~0 6000 strict replace force

execute if score #rg_shoot_da_sheep_mod switch.data matches 4 at @s in switch:game run particle cloud 10036 ~0.5 6020 4 0 10 0 250 force
execute if score #rg_shoot_da_sheep_mod switch.data matches 4 at @s run clone from minecraft:overworld 10032 ~ 6000 10040 ~ 6040 to switch:game 10032 ~0 6000 strict replace force

scoreboard players add #rg_shoot_da_sheep_mod switch.data 1
execute if score #rg_shoot_da_sheep_mod switch.data matches 5 in switch:game run kill @e[type=item,x=10020,y=100,z=6020,distance=..1000]
execute if score #rg_shoot_da_sheep_mod switch.data matches 5 run scoreboard players add #rg_shoot_da_sheep_y switch.data 1
execute if score #rg_shoot_da_sheep_mod switch.data matches 5 run scoreboard players set #rg_shoot_da_sheep_mod switch.data 0

kill @s

