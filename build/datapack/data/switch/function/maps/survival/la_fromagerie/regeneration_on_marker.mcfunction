
#> switch:maps/survival/la_fromagerie/regeneration_on_marker
#
# @within	switch:maps/survival/la_fromagerie/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_la_fromagerie_y switch.data

execute if score #rg_la_fromagerie_mod switch.data matches 0 at @s in switch:game run particle cloud 4004 ~0.5 -7951 4 0 24 0 250 force
execute if score #rg_la_fromagerie_mod switch.data matches 0 at @s run clone from minecraft:overworld 4000 ~ -8000 4009 ~ -7901 to switch:game 4000 ~0 -8000 strict replace force

execute if score #rg_la_fromagerie_mod switch.data matches 1 at @s in switch:game run particle cloud 4014 ~0.5 -7951 4 0 24 0 250 force
execute if score #rg_la_fromagerie_mod switch.data matches 1 at @s run clone from minecraft:overworld 4010 ~ -8000 4019 ~ -7901 to switch:game 4010 ~0 -8000 strict replace force

execute if score #rg_la_fromagerie_mod switch.data matches 2 at @s in switch:game run particle cloud 4024 ~0.5 -7951 4 0 24 0 250 force
execute if score #rg_la_fromagerie_mod switch.data matches 2 at @s run clone from minecraft:overworld 4020 ~ -8000 4029 ~ -7901 to switch:game 4020 ~0 -8000 strict replace force

execute if score #rg_la_fromagerie_mod switch.data matches 3 at @s in switch:game run particle cloud 4034 ~0.5 -7951 4 0 24 0 250 force
execute if score #rg_la_fromagerie_mod switch.data matches 3 at @s run clone from minecraft:overworld 4030 ~ -8000 4039 ~ -7901 to switch:game 4030 ~0 -8000 strict replace force

execute if score #rg_la_fromagerie_mod switch.data matches 4 at @s in switch:game run particle cloud 4044 ~0.5 -7951 4 0 24 0 250 force
execute if score #rg_la_fromagerie_mod switch.data matches 4 at @s run clone from minecraft:overworld 4040 ~ -8000 4049 ~ -7901 to switch:game 4040 ~0 -8000 strict replace force

execute if score #rg_la_fromagerie_mod switch.data matches 5 at @s in switch:game run particle cloud 4054 ~0.5 -7951 4 0 24 0 250 force
execute if score #rg_la_fromagerie_mod switch.data matches 5 at @s run clone from minecraft:overworld 4050 ~ -8000 4058 ~ -7901 to switch:game 4050 ~0 -8000 strict replace force

execute if score #rg_la_fromagerie_mod switch.data matches 6 at @s in switch:game run particle cloud 4063 ~0.5 -7951 4 0 24 0 250 force
execute if score #rg_la_fromagerie_mod switch.data matches 6 at @s run clone from minecraft:overworld 4059 ~ -8000 4068 ~ -7901 to switch:game 4059 ~0 -8000 strict replace force

execute if score #rg_la_fromagerie_mod switch.data matches 7 at @s in switch:game run particle cloud 4073 ~0.5 -7951 4 0 24 0 250 force
execute if score #rg_la_fromagerie_mod switch.data matches 7 at @s run clone from minecraft:overworld 4069 ~ -8000 4078 ~ -7901 to switch:game 4069 ~0 -8000 strict replace force

execute if score #rg_la_fromagerie_mod switch.data matches 8 at @s in switch:game run particle cloud 4083 ~0.5 -7951 4 0 24 0 250 force
execute if score #rg_la_fromagerie_mod switch.data matches 8 at @s run clone from minecraft:overworld 4079 ~ -8000 4088 ~ -7901 to switch:game 4079 ~0 -8000 strict replace force

execute if score #rg_la_fromagerie_mod switch.data matches 9 at @s in switch:game run particle cloud 4094 ~0.5 -7951 5 0 24 0 250 force
execute if score #rg_la_fromagerie_mod switch.data matches 9 at @s run clone from minecraft:overworld 4089 ~ -8000 4099 ~ -7901 to switch:game 4089 ~0 -8000 strict replace force

scoreboard players add #rg_la_fromagerie_mod switch.data 1
execute if score #rg_la_fromagerie_mod switch.data matches 10 in switch:game run kill @e[type=item,x=4049,y=100,z=-7950,distance=..1000]
execute if score #rg_la_fromagerie_mod switch.data matches 10 run scoreboard players add #rg_la_fromagerie_y switch.data 1
execute if score #rg_la_fromagerie_mod switch.data matches 10 run scoreboard players set #rg_la_fromagerie_mod switch.data 0

kill @s

