
#> switch:maps/survival/zonweeb_main/regeneration_on_marker
#
# @within	switch:maps/survival/zonweeb_main/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_zonweeb_main_y switch.data

execute if score #rg_zonweeb_main_mod switch.data matches 0 at @s in switch:game run particle cloud 6004 ~0.5 50 4 0 25 0 250 force
execute if score #rg_zonweeb_main_mod switch.data matches 0 at @s run clone from minecraft:overworld 6000 ~ 0 6009 ~ 100 to switch:game 6000 ~0 0 strict replace force

execute if score #rg_zonweeb_main_mod switch.data matches 1 at @s in switch:game run particle cloud 6014 ~0.5 50 4 0 25 0 250 force
execute if score #rg_zonweeb_main_mod switch.data matches 1 at @s run clone from minecraft:overworld 6010 ~ 0 6019 ~ 100 to switch:game 6010 ~0 0 strict replace force

execute if score #rg_zonweeb_main_mod switch.data matches 2 at @s in switch:game run particle cloud 6024 ~0.5 50 4 0 25 0 250 force
execute if score #rg_zonweeb_main_mod switch.data matches 2 at @s run clone from minecraft:overworld 6020 ~ 0 6029 ~ 100 to switch:game 6020 ~0 0 strict replace force

execute if score #rg_zonweeb_main_mod switch.data matches 3 at @s in switch:game run particle cloud 6034 ~0.5 50 4 0 25 0 250 force
execute if score #rg_zonweeb_main_mod switch.data matches 3 at @s run clone from minecraft:overworld 6030 ~ 0 6039 ~ 100 to switch:game 6030 ~0 0 strict replace force

execute if score #rg_zonweeb_main_mod switch.data matches 4 at @s in switch:game run particle cloud 6044 ~0.5 50 4 0 25 0 250 force
execute if score #rg_zonweeb_main_mod switch.data matches 4 at @s run clone from minecraft:overworld 6040 ~ 0 6049 ~ 100 to switch:game 6040 ~0 0 strict replace force

execute if score #rg_zonweeb_main_mod switch.data matches 5 at @s in switch:game run particle cloud 6054 ~0.5 50 4 0 25 0 250 force
execute if score #rg_zonweeb_main_mod switch.data matches 5 at @s run clone from minecraft:overworld 6050 ~ 0 6059 ~ 100 to switch:game 6050 ~0 0 strict replace force

execute if score #rg_zonweeb_main_mod switch.data matches 6 at @s in switch:game run particle cloud 6064 ~0.5 50 4 0 25 0 250 force
execute if score #rg_zonweeb_main_mod switch.data matches 6 at @s run clone from minecraft:overworld 6060 ~ 0 6069 ~ 100 to switch:game 6060 ~0 0 strict replace force

execute if score #rg_zonweeb_main_mod switch.data matches 7 at @s in switch:game run particle cloud 6074 ~0.5 50 4 0 25 0 250 force
execute if score #rg_zonweeb_main_mod switch.data matches 7 at @s run clone from minecraft:overworld 6070 ~ 0 6079 ~ 100 to switch:game 6070 ~0 0 strict replace force

execute if score #rg_zonweeb_main_mod switch.data matches 8 at @s in switch:game run particle cloud 6084 ~0.5 50 4 0 25 0 250 force
execute if score #rg_zonweeb_main_mod switch.data matches 8 at @s run clone from minecraft:overworld 6080 ~ 0 6089 ~ 100 to switch:game 6080 ~0 0 strict replace force

execute if score #rg_zonweeb_main_mod switch.data matches 9 at @s in switch:game run particle cloud 6095 ~0.5 50 5 0 25 0 250 force
execute if score #rg_zonweeb_main_mod switch.data matches 9 at @s run clone from minecraft:overworld 6090 ~ 0 6100 ~ 100 to switch:game 6090 ~0 0 strict replace force

scoreboard players add #rg_zonweeb_main_mod switch.data 1
execute if score #rg_zonweeb_main_mod switch.data matches 10 in switch:game run kill @e[type=item,x=6050,y=100,z=50,distance=..1000]
execute if score #rg_zonweeb_main_mod switch.data matches 10 run scoreboard players add #rg_zonweeb_main_y switch.data 1
execute if score #rg_zonweeb_main_mod switch.data matches 10 run scoreboard players set #rg_zonweeb_main_mod switch.data 0

kill @s

