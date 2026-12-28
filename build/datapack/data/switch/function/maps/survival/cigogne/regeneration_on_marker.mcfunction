
#> switch:maps/survival/cigogne/regeneration_on_marker
#
# @within	switch:maps/survival/cigogne/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_cigogne_y switch.data

execute if score #rg_cigogne_mod switch.data matches 0 at @s in switch:game run particle cloud 8004 ~0.5 10054 4 0 27 0 250 force
execute if score #rg_cigogne_mod switch.data matches 0 at @s run clone from minecraft:overworld 8000 ~ 10000 8009 ~ 10108 to switch:game 8000 ~0 10000 strict replace force

execute if score #rg_cigogne_mod switch.data matches 1 at @s in switch:game run particle cloud 8014 ~0.5 10054 4 0 27 0 250 force
execute if score #rg_cigogne_mod switch.data matches 1 at @s run clone from minecraft:overworld 8010 ~ 10000 8019 ~ 10108 to switch:game 8010 ~0 10000 strict replace force

execute if score #rg_cigogne_mod switch.data matches 2 at @s in switch:game run particle cloud 8024 ~0.5 10054 4 0 27 0 250 force
execute if score #rg_cigogne_mod switch.data matches 2 at @s run clone from minecraft:overworld 8020 ~ 10000 8028 ~ 10108 to switch:game 8020 ~0 10000 strict replace force

execute if score #rg_cigogne_mod switch.data matches 3 at @s in switch:game run particle cloud 8033 ~0.5 10054 4 0 27 0 250 force
execute if score #rg_cigogne_mod switch.data matches 3 at @s run clone from minecraft:overworld 8029 ~ 10000 8038 ~ 10108 to switch:game 8029 ~0 10000 strict replace force

execute if score #rg_cigogne_mod switch.data matches 4 at @s in switch:game run particle cloud 8043 ~0.5 10054 4 0 27 0 250 force
execute if score #rg_cigogne_mod switch.data matches 4 at @s run clone from minecraft:overworld 8039 ~ 10000 8048 ~ 10108 to switch:game 8039 ~0 10000 strict replace force

execute if score #rg_cigogne_mod switch.data matches 5 at @s in switch:game run particle cloud 8053 ~0.5 10054 4 0 27 0 250 force
execute if score #rg_cigogne_mod switch.data matches 5 at @s run clone from minecraft:overworld 8049 ~ 10000 8058 ~ 10108 to switch:game 8049 ~0 10000 strict replace force

execute if score #rg_cigogne_mod switch.data matches 6 at @s in switch:game run particle cloud 8063 ~0.5 10054 4 0 27 0 250 force
execute if score #rg_cigogne_mod switch.data matches 6 at @s run clone from minecraft:overworld 8059 ~ 10000 8068 ~ 10108 to switch:game 8059 ~0 10000 strict replace force

execute if score #rg_cigogne_mod switch.data matches 7 at @s in switch:game run particle cloud 8073 ~0.5 10054 4 0 27 0 250 force
execute if score #rg_cigogne_mod switch.data matches 7 at @s run clone from minecraft:overworld 8069 ~ 10000 8078 ~ 10108 to switch:game 8069 ~0 10000 strict replace force

execute if score #rg_cigogne_mod switch.data matches 8 at @s in switch:game run particle cloud 8083 ~0.5 10054 4 0 27 0 250 force
execute if score #rg_cigogne_mod switch.data matches 8 at @s run clone from minecraft:overworld 8079 ~ 10000 8087 ~ 10108 to switch:game 8079 ~0 10000 strict replace force

execute if score #rg_cigogne_mod switch.data matches 9 at @s in switch:game run particle cloud 8092 ~0.5 10054 4 0 27 0 250 force
execute if score #rg_cigogne_mod switch.data matches 9 at @s run clone from minecraft:overworld 8088 ~ 10000 8097 ~ 10108 to switch:game 8088 ~0 10000 strict replace force

execute if score #rg_cigogne_mod switch.data matches 10 at @s in switch:game run particle cloud 8103 ~0.5 10054 5 0 27 0 250 force
execute if score #rg_cigogne_mod switch.data matches 10 at @s run clone from minecraft:overworld 8098 ~ 10000 8108 ~ 10108 to switch:game 8098 ~0 10000 strict replace force

scoreboard players add #rg_cigogne_mod switch.data 1
execute if score #rg_cigogne_mod switch.data matches 11 in switch:game run kill @e[type=item,x=8054,y=100,z=10054,distance=..1000]
execute if score #rg_cigogne_mod switch.data matches 11 run scoreboard players add #rg_cigogne_y switch.data 1
execute if score #rg_cigogne_mod switch.data matches 11 run scoreboard players set #rg_cigogne_mod switch.data 0

kill @s

