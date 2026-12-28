
#> switch:maps/survival/warden_forest/regeneration_on_marker
#
# @within	switch:maps/survival/warden_forest/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_warden_forest_y switch.data

execute if score #rg_warden_forest_mod switch.data matches 0 at @s in switch:game run particle cloud 4017 ~0.5 2079 4 0 33 0 250 force
execute if score #rg_warden_forest_mod switch.data matches 0 at @s run clone from minecraft:overworld 4013 ~ 2013 4021 ~ 2145 to switch:game 4013 ~0 2013 strict replace force

execute if score #rg_warden_forest_mod switch.data matches 1 at @s in switch:game run particle cloud 4026 ~0.5 2079 4 0 33 0 250 force
execute if score #rg_warden_forest_mod switch.data matches 1 at @s run clone from minecraft:overworld 4022 ~ 2013 4031 ~ 2145 to switch:game 4022 ~0 2013 strict replace force

execute if score #rg_warden_forest_mod switch.data matches 2 at @s in switch:game run particle cloud 4036 ~0.5 2079 4 0 33 0 250 force
execute if score #rg_warden_forest_mod switch.data matches 2 at @s run clone from minecraft:overworld 4032 ~ 2013 4040 ~ 2145 to switch:game 4032 ~0 2013 strict replace force

execute if score #rg_warden_forest_mod switch.data matches 3 at @s in switch:game run particle cloud 4045 ~0.5 2079 4 0 33 0 250 force
execute if score #rg_warden_forest_mod switch.data matches 3 at @s run clone from minecraft:overworld 4041 ~ 2013 4050 ~ 2145 to switch:game 4041 ~0 2013 strict replace force

execute if score #rg_warden_forest_mod switch.data matches 4 at @s in switch:game run particle cloud 4055 ~0.5 2079 4 0 33 0 250 force
execute if score #rg_warden_forest_mod switch.data matches 4 at @s run clone from minecraft:overworld 4051 ~ 2013 4059 ~ 2145 to switch:game 4051 ~0 2013 strict replace force

execute if score #rg_warden_forest_mod switch.data matches 5 at @s in switch:game run particle cloud 4064 ~0.5 2079 4 0 33 0 250 force
execute if score #rg_warden_forest_mod switch.data matches 5 at @s run clone from minecraft:overworld 4060 ~ 2013 4069 ~ 2145 to switch:game 4060 ~0 2013 strict replace force

execute if score #rg_warden_forest_mod switch.data matches 6 at @s in switch:game run particle cloud 4074 ~0.5 2079 4 0 33 0 250 force
execute if score #rg_warden_forest_mod switch.data matches 6 at @s run clone from minecraft:overworld 4070 ~ 2013 4078 ~ 2145 to switch:game 4070 ~0 2013 strict replace force

execute if score #rg_warden_forest_mod switch.data matches 7 at @s in switch:game run particle cloud 4083 ~0.5 2079 4 0 33 0 250 force
execute if score #rg_warden_forest_mod switch.data matches 7 at @s run clone from minecraft:overworld 4079 ~ 2013 4087 ~ 2145 to switch:game 4079 ~0 2013 strict replace force

execute if score #rg_warden_forest_mod switch.data matches 8 at @s in switch:game run particle cloud 4092 ~0.5 2079 4 0 33 0 250 force
execute if score #rg_warden_forest_mod switch.data matches 8 at @s run clone from minecraft:overworld 4088 ~ 2013 4097 ~ 2145 to switch:game 4088 ~0 2013 strict replace force

execute if score #rg_warden_forest_mod switch.data matches 9 at @s in switch:game run particle cloud 4102 ~0.5 2079 4 0 33 0 250 force
execute if score #rg_warden_forest_mod switch.data matches 9 at @s run clone from minecraft:overworld 4098 ~ 2013 4106 ~ 2145 to switch:game 4098 ~0 2013 strict replace force

execute if score #rg_warden_forest_mod switch.data matches 10 at @s in switch:game run particle cloud 4111 ~0.5 2079 4 0 33 0 250 force
execute if score #rg_warden_forest_mod switch.data matches 10 at @s run clone from minecraft:overworld 4107 ~ 2013 4116 ~ 2145 to switch:game 4107 ~0 2013 strict replace force

execute if score #rg_warden_forest_mod switch.data matches 11 at @s in switch:game run particle cloud 4121 ~0.5 2079 4 0 33 0 250 force
execute if score #rg_warden_forest_mod switch.data matches 11 at @s run clone from minecraft:overworld 4117 ~ 2013 4125 ~ 2145 to switch:game 4117 ~0 2013 strict replace force

execute if score #rg_warden_forest_mod switch.data matches 12 at @s in switch:game run particle cloud 4130 ~0.5 2079 4 0 33 0 250 force
execute if score #rg_warden_forest_mod switch.data matches 12 at @s run clone from minecraft:overworld 4126 ~ 2013 4135 ~ 2145 to switch:game 4126 ~0 2013 strict replace force

execute if score #rg_warden_forest_mod switch.data matches 13 at @s in switch:game run particle cloud 4140 ~0.5 2079 4 0 33 0 250 force
execute if score #rg_warden_forest_mod switch.data matches 13 at @s run clone from minecraft:overworld 4136 ~ 2013 4145 ~ 2145 to switch:game 4136 ~0 2013 strict replace force

scoreboard players add #rg_warden_forest_mod switch.data 1
execute if score #rg_warden_forest_mod switch.data matches 14 in switch:game run kill @e[type=item,x=4079,y=100,z=2079,distance=..1000]
execute if score #rg_warden_forest_mod switch.data matches 14 run scoreboard players add #rg_warden_forest_y switch.data 1
execute if score #rg_warden_forest_mod switch.data matches 14 run scoreboard players set #rg_warden_forest_mod switch.data 0

kill @s

