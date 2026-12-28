
#> switch:maps/survival/pitchout_halloween/regeneration_on_marker
#
# @within	switch:maps/survival/pitchout_halloween/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_pitchout_halloween_y switch.data

execute if score #rg_pitchout_halloween_mod switch.data matches 0 at @s in switch:game run particle cloud 10004 ~0.5 10061 4 0 30 0 250 force
execute if score #rg_pitchout_halloween_mod switch.data matches 0 at @s run clone from minecraft:overworld 10000 ~ 10000 10008 ~ 10122 to switch:game 10000 ~0 10000 strict replace force

execute if score #rg_pitchout_halloween_mod switch.data matches 1 at @s in switch:game run particle cloud 10013 ~0.5 10061 4 0 30 0 250 force
execute if score #rg_pitchout_halloween_mod switch.data matches 1 at @s run clone from minecraft:overworld 10009 ~ 10000 10018 ~ 10122 to switch:game 10009 ~0 10000 strict replace force

execute if score #rg_pitchout_halloween_mod switch.data matches 2 at @s in switch:game run particle cloud 10023 ~0.5 10061 4 0 30 0 250 force
execute if score #rg_pitchout_halloween_mod switch.data matches 2 at @s run clone from minecraft:overworld 10019 ~ 10000 10027 ~ 10122 to switch:game 10019 ~0 10000 strict replace force

execute if score #rg_pitchout_halloween_mod switch.data matches 3 at @s in switch:game run particle cloud 10032 ~0.5 10061 4 0 30 0 250 force
execute if score #rg_pitchout_halloween_mod switch.data matches 3 at @s run clone from minecraft:overworld 10028 ~ 10000 10037 ~ 10122 to switch:game 10028 ~0 10000 strict replace force

execute if score #rg_pitchout_halloween_mod switch.data matches 4 at @s in switch:game run particle cloud 10042 ~0.5 10061 4 0 30 0 250 force
execute if score #rg_pitchout_halloween_mod switch.data matches 4 at @s run clone from minecraft:overworld 10038 ~ 10000 10046 ~ 10122 to switch:game 10038 ~0 10000 strict replace force

execute if score #rg_pitchout_halloween_mod switch.data matches 5 at @s in switch:game run particle cloud 10051 ~0.5 10061 4 0 30 0 250 force
execute if score #rg_pitchout_halloween_mod switch.data matches 5 at @s run clone from minecraft:overworld 10047 ~ 10000 10055 ~ 10122 to switch:game 10047 ~0 10000 strict replace force

execute if score #rg_pitchout_halloween_mod switch.data matches 6 at @s in switch:game run particle cloud 10060 ~0.5 10061 4 0 30 0 250 force
execute if score #rg_pitchout_halloween_mod switch.data matches 6 at @s run clone from minecraft:overworld 10056 ~ 10000 10065 ~ 10122 to switch:game 10056 ~0 10000 strict replace force

execute if score #rg_pitchout_halloween_mod switch.data matches 7 at @s in switch:game run particle cloud 10070 ~0.5 10061 4 0 30 0 250 force
execute if score #rg_pitchout_halloween_mod switch.data matches 7 at @s run clone from minecraft:overworld 10066 ~ 10000 10074 ~ 10122 to switch:game 10066 ~0 10000 strict replace force

execute if score #rg_pitchout_halloween_mod switch.data matches 8 at @s in switch:game run particle cloud 10079 ~0.5 10061 4 0 30 0 250 force
execute if score #rg_pitchout_halloween_mod switch.data matches 8 at @s run clone from minecraft:overworld 10075 ~ 10000 10083 ~ 10122 to switch:game 10075 ~0 10000 strict replace force

execute if score #rg_pitchout_halloween_mod switch.data matches 9 at @s in switch:game run particle cloud 10088 ~0.5 10061 4 0 30 0 250 force
execute if score #rg_pitchout_halloween_mod switch.data matches 9 at @s run clone from minecraft:overworld 10084 ~ 10000 10093 ~ 10122 to switch:game 10084 ~0 10000 strict replace force

execute if score #rg_pitchout_halloween_mod switch.data matches 10 at @s in switch:game run particle cloud 10098 ~0.5 10061 4 0 30 0 250 force
execute if score #rg_pitchout_halloween_mod switch.data matches 10 at @s run clone from minecraft:overworld 10094 ~ 10000 10102 ~ 10122 to switch:game 10094 ~0 10000 strict replace force

execute if score #rg_pitchout_halloween_mod switch.data matches 11 at @s in switch:game run particle cloud 10107 ~0.5 10061 4 0 30 0 250 force
execute if score #rg_pitchout_halloween_mod switch.data matches 11 at @s run clone from minecraft:overworld 10103 ~ 10000 10112 ~ 10122 to switch:game 10103 ~0 10000 strict replace force

execute if score #rg_pitchout_halloween_mod switch.data matches 12 at @s in switch:game run particle cloud 10117 ~0.5 10061 4 0 30 0 250 force
execute if score #rg_pitchout_halloween_mod switch.data matches 12 at @s run clone from minecraft:overworld 10113 ~ 10000 10122 ~ 10122 to switch:game 10113 ~0 10000 strict replace force

scoreboard players add #rg_pitchout_halloween_mod switch.data 1
execute if score #rg_pitchout_halloween_mod switch.data matches 13 in switch:game run kill @e[type=item,x=10061,y=100,z=10061,distance=..1000]
execute if score #rg_pitchout_halloween_mod switch.data matches 13 run scoreboard players add #rg_pitchout_halloween_y switch.data 1
execute if score #rg_pitchout_halloween_mod switch.data matches 13 run scoreboard players set #rg_pitchout_halloween_mod switch.data 0

kill @s

