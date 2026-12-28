
#> switch:maps/survival/bombardement/regeneration_on_marker
#
# @within	switch:maps/survival/bombardement/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_bombardement_y switch.data

execute if score #rg_bombardement_mod switch.data matches 0 at @s in switch:game run particle cloud 10005 ~0.5 2043 5 0 21 0 250 force
execute if score #rg_bombardement_mod switch.data matches 0 at @s run clone from minecraft:overworld 10000 ~ 2000 10011 ~ 2087 to switch:game 10000 ~0 2000 strict replace force

execute if score #rg_bombardement_mod switch.data matches 1 at @s in switch:game run particle cloud 10017 ~0.5 2043 5 0 21 0 250 force
execute if score #rg_bombardement_mod switch.data matches 1 at @s run clone from minecraft:overworld 10012 ~ 2000 10022 ~ 2087 to switch:game 10012 ~0 2000 strict replace force

execute if score #rg_bombardement_mod switch.data matches 2 at @s in switch:game run particle cloud 10028 ~0.5 2043 5 0 21 0 250 force
execute if score #rg_bombardement_mod switch.data matches 2 at @s run clone from minecraft:overworld 10023 ~ 2000 10033 ~ 2087 to switch:game 10023 ~0 2000 strict replace force

execute if score #rg_bombardement_mod switch.data matches 3 at @s in switch:game run particle cloud 10039 ~0.5 2043 5 0 21 0 250 force
execute if score #rg_bombardement_mod switch.data matches 3 at @s run clone from minecraft:overworld 10034 ~ 2000 10045 ~ 2087 to switch:game 10034 ~0 2000 strict replace force

execute if score #rg_bombardement_mod switch.data matches 4 at @s in switch:game run particle cloud 10051 ~0.5 2043 5 0 21 0 250 force
execute if score #rg_bombardement_mod switch.data matches 4 at @s run clone from minecraft:overworld 10046 ~ 2000 10057 ~ 2087 to switch:game 10046 ~0 2000 strict replace force

execute if score #rg_bombardement_mod switch.data matches 5 at @s in switch:game run particle cloud 10063 ~0.5 2043 5 0 21 0 250 force
execute if score #rg_bombardement_mod switch.data matches 5 at @s run clone from minecraft:overworld 10058 ~ 2000 10068 ~ 2087 to switch:game 10058 ~0 2000 strict replace force

execute if score #rg_bombardement_mod switch.data matches 6 at @s in switch:game run particle cloud 10074 ~0.5 2043 5 0 21 0 250 force
execute if score #rg_bombardement_mod switch.data matches 6 at @s run clone from minecraft:overworld 10069 ~ 2000 10079 ~ 2087 to switch:game 10069 ~0 2000 strict replace force

execute if score #rg_bombardement_mod switch.data matches 7 at @s in switch:game run particle cloud 10085 ~0.5 2043 5 0 21 0 250 force
execute if score #rg_bombardement_mod switch.data matches 7 at @s run clone from minecraft:overworld 10080 ~ 2000 10091 ~ 2087 to switch:game 10080 ~0 2000 strict replace force

execute if score #rg_bombardement_mod switch.data matches 8 at @s in switch:game run particle cloud 10097 ~0.5 2043 5 0 21 0 250 force
execute if score #rg_bombardement_mod switch.data matches 8 at @s run clone from minecraft:overworld 10092 ~ 2000 10103 ~ 2087 to switch:game 10092 ~0 2000 strict replace force

execute if score #rg_bombardement_mod switch.data matches 9 at @s in switch:game run particle cloud 10109 ~0.5 2043 5 0 21 0 250 force
execute if score #rg_bombardement_mod switch.data matches 9 at @s run clone from minecraft:overworld 10104 ~ 2000 10115 ~ 2087 to switch:game 10104 ~0 2000 strict replace force

scoreboard players add #rg_bombardement_mod switch.data 1
execute if score #rg_bombardement_mod switch.data matches 10 in switch:game run kill @e[type=item,x=10057,y=100,z=2043,distance=..1000]
execute if score #rg_bombardement_mod switch.data matches 10 run scoreboard players add #rg_bombardement_y switch.data 1
execute if score #rg_bombardement_mod switch.data matches 10 run scoreboard players set #rg_bombardement_mod switch.data 0

kill @s

