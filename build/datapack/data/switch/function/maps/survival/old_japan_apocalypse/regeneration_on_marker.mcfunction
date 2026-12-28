
#> switch:maps/survival/old_japan_apocalypse/regeneration_on_marker
#
# @within	switch:maps/survival/old_japan_apocalypse/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_old_japan_apocalypse_y switch.data

execute if score #rg_old_japan_apocalypse_mod switch.data matches 0 at @s in switch:game run particle cloud 4004 ~0.5 10051 4 0 25 0 250 force
execute if score #rg_old_japan_apocalypse_mod switch.data matches 0 at @s run clone from minecraft:overworld 4000 ~ 10000 4009 ~ 10102 to switch:game 4000 ~0 10000 strict replace force

execute if score #rg_old_japan_apocalypse_mod switch.data matches 1 at @s in switch:game run particle cloud 4014 ~0.5 10051 4 0 25 0 250 force
execute if score #rg_old_japan_apocalypse_mod switch.data matches 1 at @s run clone from minecraft:overworld 4010 ~ 10000 4019 ~ 10102 to switch:game 4010 ~0 10000 strict replace force

execute if score #rg_old_japan_apocalypse_mod switch.data matches 2 at @s in switch:game run particle cloud 4025 ~0.5 10051 5 0 25 0 250 force
execute if score #rg_old_japan_apocalypse_mod switch.data matches 2 at @s run clone from minecraft:overworld 4020 ~ 10000 4030 ~ 10102 to switch:game 4020 ~0 10000 strict replace force

execute if score #rg_old_japan_apocalypse_mod switch.data matches 3 at @s in switch:game run particle cloud 4035 ~0.5 10051 4 0 25 0 250 force
execute if score #rg_old_japan_apocalypse_mod switch.data matches 3 at @s run clone from minecraft:overworld 4031 ~ 10000 4040 ~ 10102 to switch:game 4031 ~0 10000 strict replace force

execute if score #rg_old_japan_apocalypse_mod switch.data matches 4 at @s in switch:game run particle cloud 4045 ~0.5 10051 4 0 25 0 250 force
execute if score #rg_old_japan_apocalypse_mod switch.data matches 4 at @s run clone from minecraft:overworld 4041 ~ 10000 4050 ~ 10102 to switch:game 4041 ~0 10000 strict replace force

execute if score #rg_old_japan_apocalypse_mod switch.data matches 5 at @s in switch:game run particle cloud 4055 ~0.5 10051 4 0 25 0 250 force
execute if score #rg_old_japan_apocalypse_mod switch.data matches 5 at @s run clone from minecraft:overworld 4051 ~ 10000 4060 ~ 10102 to switch:game 4051 ~0 10000 strict replace force

execute if score #rg_old_japan_apocalypse_mod switch.data matches 6 at @s in switch:game run particle cloud 4065 ~0.5 10051 4 0 25 0 250 force
execute if score #rg_old_japan_apocalypse_mod switch.data matches 6 at @s run clone from minecraft:overworld 4061 ~ 10000 4070 ~ 10102 to switch:game 4061 ~0 10000 strict replace force

execute if score #rg_old_japan_apocalypse_mod switch.data matches 7 at @s in switch:game run particle cloud 4076 ~0.5 10051 5 0 25 0 250 force
execute if score #rg_old_japan_apocalypse_mod switch.data matches 7 at @s run clone from minecraft:overworld 4071 ~ 10000 4081 ~ 10102 to switch:game 4071 ~0 10000 strict replace force

execute if score #rg_old_japan_apocalypse_mod switch.data matches 8 at @s in switch:game run particle cloud 4086 ~0.5 10051 4 0 25 0 250 force
execute if score #rg_old_japan_apocalypse_mod switch.data matches 8 at @s run clone from minecraft:overworld 4082 ~ 10000 4091 ~ 10102 to switch:game 4082 ~0 10000 strict replace force

execute if score #rg_old_japan_apocalypse_mod switch.data matches 9 at @s in switch:game run particle cloud 4097 ~0.5 10051 5 0 25 0 250 force
execute if score #rg_old_japan_apocalypse_mod switch.data matches 9 at @s run clone from minecraft:overworld 4092 ~ 10000 4102 ~ 10102 to switch:game 4092 ~0 10000 strict replace force

scoreboard players add #rg_old_japan_apocalypse_mod switch.data 1
execute if score #rg_old_japan_apocalypse_mod switch.data matches 10 in switch:game run kill @e[type=item,x=4051,y=100,z=10051,distance=..1000]
execute if score #rg_old_japan_apocalypse_mod switch.data matches 10 run scoreboard players add #rg_old_japan_apocalypse_y switch.data 1
execute if score #rg_old_japan_apocalypse_mod switch.data matches 10 run scoreboard players set #rg_old_japan_apocalypse_mod switch.data 0

kill @s

