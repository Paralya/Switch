
#> switch:maps/survival/ancienne_egypte_2013/regeneration_on_marker
#
# @within	switch:maps/survival/ancienne_egypte_2013/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_ancienne_egypte_2013_y switch.data

execute if score #rg_ancienne_egypte_2013_mod switch.data matches 0 at @s in switch:game run particle cloud 6004 ~0.5 10056 4 0 28 0 250 force
execute if score #rg_ancienne_egypte_2013_mod switch.data matches 0 at @s run clone from minecraft:overworld 6000 ~ 10000 6009 ~ 10113 to switch:game 6000 ~0 10000 strict replace force

execute if score #rg_ancienne_egypte_2013_mod switch.data matches 1 at @s in switch:game run particle cloud 6014 ~0.5 10056 4 0 28 0 250 force
execute if score #rg_ancienne_egypte_2013_mod switch.data matches 1 at @s run clone from minecraft:overworld 6010 ~ 10000 6018 ~ 10113 to switch:game 6010 ~0 10000 strict replace force

execute if score #rg_ancienne_egypte_2013_mod switch.data matches 2 at @s in switch:game run particle cloud 6023 ~0.5 10056 4 0 28 0 250 force
execute if score #rg_ancienne_egypte_2013_mod switch.data matches 2 at @s run clone from minecraft:overworld 6019 ~ 10000 6027 ~ 10113 to switch:game 6019 ~0 10000 strict replace force

execute if score #rg_ancienne_egypte_2013_mod switch.data matches 3 at @s in switch:game run particle cloud 6032 ~0.5 10056 4 0 28 0 250 force
execute if score #rg_ancienne_egypte_2013_mod switch.data matches 3 at @s run clone from minecraft:overworld 6028 ~ 10000 6037 ~ 10113 to switch:game 6028 ~0 10000 strict replace force

execute if score #rg_ancienne_egypte_2013_mod switch.data matches 4 at @s in switch:game run particle cloud 6042 ~0.5 10056 4 0 28 0 250 force
execute if score #rg_ancienne_egypte_2013_mod switch.data matches 4 at @s run clone from minecraft:overworld 6038 ~ 10000 6047 ~ 10113 to switch:game 6038 ~0 10000 strict replace force

execute if score #rg_ancienne_egypte_2013_mod switch.data matches 5 at @s in switch:game run particle cloud 6052 ~0.5 10056 4 0 28 0 250 force
execute if score #rg_ancienne_egypte_2013_mod switch.data matches 5 at @s run clone from minecraft:overworld 6048 ~ 10000 6056 ~ 10113 to switch:game 6048 ~0 10000 strict replace force

execute if score #rg_ancienne_egypte_2013_mod switch.data matches 6 at @s in switch:game run particle cloud 6061 ~0.5 10056 4 0 28 0 250 force
execute if score #rg_ancienne_egypte_2013_mod switch.data matches 6 at @s run clone from minecraft:overworld 6057 ~ 10000 6065 ~ 10113 to switch:game 6057 ~0 10000 strict replace force

execute if score #rg_ancienne_egypte_2013_mod switch.data matches 7 at @s in switch:game run particle cloud 6070 ~0.5 10056 4 0 28 0 250 force
execute if score #rg_ancienne_egypte_2013_mod switch.data matches 7 at @s run clone from minecraft:overworld 6066 ~ 10000 6075 ~ 10113 to switch:game 6066 ~0 10000 strict replace force

execute if score #rg_ancienne_egypte_2013_mod switch.data matches 8 at @s in switch:game run particle cloud 6080 ~0.5 10056 4 0 28 0 250 force
execute if score #rg_ancienne_egypte_2013_mod switch.data matches 8 at @s run clone from minecraft:overworld 6076 ~ 10000 6085 ~ 10113 to switch:game 6076 ~0 10000 strict replace force

execute if score #rg_ancienne_egypte_2013_mod switch.data matches 9 at @s in switch:game run particle cloud 6090 ~0.5 10056 4 0 28 0 250 force
execute if score #rg_ancienne_egypte_2013_mod switch.data matches 9 at @s run clone from minecraft:overworld 6086 ~ 10000 6095 ~ 10113 to switch:game 6086 ~0 10000 strict replace force

scoreboard players add #rg_ancienne_egypte_2013_mod switch.data 1
execute if score #rg_ancienne_egypte_2013_mod switch.data matches 10 in switch:game run kill @e[type=item,x=6047,y=100,z=10056,distance=..1000]
execute if score #rg_ancienne_egypte_2013_mod switch.data matches 10 run scoreboard players add #rg_ancienne_egypte_2013_y switch.data 1
execute if score #rg_ancienne_egypte_2013_mod switch.data matches 10 run scoreboard players set #rg_ancienne_egypte_2013_mod switch.data 0

kill @s

