
#> switch:maps/survival/nether_storm/regeneration_on_marker
#
# @within	switch:maps/survival/nether_storm/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_nether_storm_y switch.data

execute if score #rg_nether_storm_mod switch.data matches 0 at @s in switch:game run particle cloud 10005 ~0.5 4037 5 0 18 0 250 force
execute if score #rg_nether_storm_mod switch.data matches 0 at @s run clone from minecraft:overworld 10000 ~ 4000 10011 ~ 4074 to switch:game 10000 ~0 4000 strict replace force

execute if score #rg_nether_storm_mod switch.data matches 1 at @s in switch:game run particle cloud 10018 ~0.5 4037 6 0 18 0 250 force
execute if score #rg_nether_storm_mod switch.data matches 1 at @s run clone from minecraft:overworld 10012 ~ 4000 10024 ~ 4074 to switch:game 10012 ~0 4000 strict replace force

execute if score #rg_nether_storm_mod switch.data matches 2 at @s in switch:game run particle cloud 10030 ~0.5 4037 5 0 18 0 250 force
execute if score #rg_nether_storm_mod switch.data matches 2 at @s run clone from minecraft:overworld 10025 ~ 4000 10036 ~ 4074 to switch:game 10025 ~0 4000 strict replace force

execute if score #rg_nether_storm_mod switch.data matches 3 at @s in switch:game run particle cloud 10042 ~0.5 4037 5 0 18 0 250 force
execute if score #rg_nether_storm_mod switch.data matches 3 at @s run clone from minecraft:overworld 10037 ~ 4000 10048 ~ 4074 to switch:game 10037 ~0 4000 strict replace force

execute if score #rg_nether_storm_mod switch.data matches 4 at @s in switch:game run particle cloud 10055 ~0.5 4037 6 0 18 0 250 force
execute if score #rg_nether_storm_mod switch.data matches 4 at @s run clone from minecraft:overworld 10049 ~ 4000 10061 ~ 4074 to switch:game 10049 ~0 4000 strict replace force

execute if score #rg_nether_storm_mod switch.data matches 5 at @s in switch:game run particle cloud 10067 ~0.5 4037 5 0 18 0 250 force
execute if score #rg_nether_storm_mod switch.data matches 5 at @s run clone from minecraft:overworld 10062 ~ 4000 10073 ~ 4074 to switch:game 10062 ~0 4000 strict replace force

execute if score #rg_nether_storm_mod switch.data matches 6 at @s in switch:game run particle cloud 10079 ~0.5 4037 5 0 18 0 250 force
execute if score #rg_nether_storm_mod switch.data matches 6 at @s run clone from minecraft:overworld 10074 ~ 4000 10085 ~ 4074 to switch:game 10074 ~0 4000 strict replace force

execute if score #rg_nether_storm_mod switch.data matches 7 at @s in switch:game run particle cloud 10092 ~0.5 4037 6 0 18 0 250 force
execute if score #rg_nether_storm_mod switch.data matches 7 at @s run clone from minecraft:overworld 10086 ~ 4000 10098 ~ 4074 to switch:game 10086 ~0 4000 strict replace force

execute if score #rg_nether_storm_mod switch.data matches 8 at @s in switch:game run particle cloud 10105 ~0.5 4037 6 0 18 0 250 force
execute if score #rg_nether_storm_mod switch.data matches 8 at @s run clone from minecraft:overworld 10099 ~ 4000 10111 ~ 4074 to switch:game 10099 ~0 4000 strict replace force

scoreboard players add #rg_nether_storm_mod switch.data 1
execute if score #rg_nether_storm_mod switch.data matches 9 in switch:game run kill @e[type=item,x=10055,y=100,z=4037,distance=..1000]
execute if score #rg_nether_storm_mod switch.data matches 9 run scoreboard players add #rg_nether_storm_y switch.data 1
execute if score #rg_nether_storm_mod switch.data matches 9 run scoreboard players set #rg_nether_storm_mod switch.data 0

kill @s

