
#> switch:maps/survival/ocean_waste/regeneration_on_marker
#
# @within	switch:maps/survival/ocean_waste/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_ocean_waste_y switch.data

execute if score #rg_ocean_waste_mod switch.data matches 0 at @s in switch:game run particle cloud 8004 ~0.5 6050 4 0 25 0 250 force
execute if score #rg_ocean_waste_mod switch.data matches 0 at @s run clone from minecraft:overworld 8000 ~ 6000 8009 ~ 6100 to switch:game 8000 ~0 6000 strict replace force

execute if score #rg_ocean_waste_mod switch.data matches 1 at @s in switch:game run particle cloud 8014 ~0.5 6050 4 0 25 0 250 force
execute if score #rg_ocean_waste_mod switch.data matches 1 at @s run clone from minecraft:overworld 8010 ~ 6000 8019 ~ 6100 to switch:game 8010 ~0 6000 strict replace force

execute if score #rg_ocean_waste_mod switch.data matches 2 at @s in switch:game run particle cloud 8024 ~0.5 6050 4 0 25 0 250 force
execute if score #rg_ocean_waste_mod switch.data matches 2 at @s run clone from minecraft:overworld 8020 ~ 6000 8029 ~ 6100 to switch:game 8020 ~0 6000 strict replace force

execute if score #rg_ocean_waste_mod switch.data matches 3 at @s in switch:game run particle cloud 8034 ~0.5 6050 4 0 25 0 250 force
execute if score #rg_ocean_waste_mod switch.data matches 3 at @s run clone from minecraft:overworld 8030 ~ 6000 8039 ~ 6100 to switch:game 8030 ~0 6000 strict replace force

execute if score #rg_ocean_waste_mod switch.data matches 4 at @s in switch:game run particle cloud 8044 ~0.5 6050 4 0 25 0 250 force
execute if score #rg_ocean_waste_mod switch.data matches 4 at @s run clone from minecraft:overworld 8040 ~ 6000 8049 ~ 6100 to switch:game 8040 ~0 6000 strict replace force

execute if score #rg_ocean_waste_mod switch.data matches 5 at @s in switch:game run particle cloud 8054 ~0.5 6050 4 0 25 0 250 force
execute if score #rg_ocean_waste_mod switch.data matches 5 at @s run clone from minecraft:overworld 8050 ~ 6000 8059 ~ 6100 to switch:game 8050 ~0 6000 strict replace force

execute if score #rg_ocean_waste_mod switch.data matches 6 at @s in switch:game run particle cloud 8064 ~0.5 6050 4 0 25 0 250 force
execute if score #rg_ocean_waste_mod switch.data matches 6 at @s run clone from minecraft:overworld 8060 ~ 6000 8069 ~ 6100 to switch:game 8060 ~0 6000 strict replace force

execute if score #rg_ocean_waste_mod switch.data matches 7 at @s in switch:game run particle cloud 8074 ~0.5 6050 4 0 25 0 250 force
execute if score #rg_ocean_waste_mod switch.data matches 7 at @s run clone from minecraft:overworld 8070 ~ 6000 8079 ~ 6100 to switch:game 8070 ~0 6000 strict replace force

execute if score #rg_ocean_waste_mod switch.data matches 8 at @s in switch:game run particle cloud 8084 ~0.5 6050 4 0 25 0 250 force
execute if score #rg_ocean_waste_mod switch.data matches 8 at @s run clone from minecraft:overworld 8080 ~ 6000 8089 ~ 6100 to switch:game 8080 ~0 6000 strict replace force

execute if score #rg_ocean_waste_mod switch.data matches 9 at @s in switch:game run particle cloud 8095 ~0.5 6050 5 0 25 0 250 force
execute if score #rg_ocean_waste_mod switch.data matches 9 at @s run clone from minecraft:overworld 8090 ~ 6000 8100 ~ 6100 to switch:game 8090 ~0 6000 strict replace force

scoreboard players add #rg_ocean_waste_mod switch.data 1
execute if score #rg_ocean_waste_mod switch.data matches 10 in switch:game run kill @e[type=item,x=8050,y=100,z=6050,distance=..1000]
execute if score #rg_ocean_waste_mod switch.data matches 10 run scoreboard players add #rg_ocean_waste_y switch.data 1
execute if score #rg_ocean_waste_mod switch.data matches 10 run scoreboard players set #rg_ocean_waste_mod switch.data 0

kill @s

