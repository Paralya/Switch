
#> switch:maps/survival/remelta_cluedo/regeneration_on_marker
#
# @within	switch:maps/survival/remelta_cluedo/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_remelta_cluedo_y switch.data

execute if score #rg_remelta_cluedo_mod switch.data matches 0 at @s in switch:game run particle cloud 10006 ~0.5 -5967 6 0 16 0 250 force
execute if score #rg_remelta_cluedo_mod switch.data matches 0 at @s run clone from minecraft:overworld 10000 ~ -6000 10012 ~ -5934 to switch:game 10000 ~0 -6000 strict replace force

execute if score #rg_remelta_cluedo_mod switch.data matches 1 at @s in switch:game run particle cloud 10018 ~0.5 -5967 5 0 16 0 250 force
execute if score #rg_remelta_cluedo_mod switch.data matches 1 at @s run clone from minecraft:overworld 10013 ~ -6000 10024 ~ -5934 to switch:game 10013 ~0 -6000 strict replace force

execute if score #rg_remelta_cluedo_mod switch.data matches 2 at @s in switch:game run particle cloud 10031 ~0.5 -5967 6 0 16 0 250 force
execute if score #rg_remelta_cluedo_mod switch.data matches 2 at @s run clone from minecraft:overworld 10025 ~ -6000 10037 ~ -5934 to switch:game 10025 ~0 -6000 strict replace force

execute if score #rg_remelta_cluedo_mod switch.data matches 3 at @s in switch:game run particle cloud 10044 ~0.5 -5967 6 0 16 0 250 force
execute if score #rg_remelta_cluedo_mod switch.data matches 3 at @s run clone from minecraft:overworld 10038 ~ -6000 10050 ~ -5934 to switch:game 10038 ~0 -6000 strict replace force

execute if score #rg_remelta_cluedo_mod switch.data matches 4 at @s in switch:game run particle cloud 10057 ~0.5 -5967 6 0 16 0 250 force
execute if score #rg_remelta_cluedo_mod switch.data matches 4 at @s run clone from minecraft:overworld 10051 ~ -6000 10063 ~ -5934 to switch:game 10051 ~0 -6000 strict replace force

execute if score #rg_remelta_cluedo_mod switch.data matches 5 at @s in switch:game run particle cloud 10069 ~0.5 -5967 5 0 16 0 250 force
execute if score #rg_remelta_cluedo_mod switch.data matches 5 at @s run clone from minecraft:overworld 10064 ~ -6000 10075 ~ -5934 to switch:game 10064 ~0 -6000 strict replace force

execute if score #rg_remelta_cluedo_mod switch.data matches 6 at @s in switch:game run particle cloud 10082 ~0.5 -5967 6 0 16 0 250 force
execute if score #rg_remelta_cluedo_mod switch.data matches 6 at @s run clone from minecraft:overworld 10076 ~ -6000 10089 ~ -5934 to switch:game 10076 ~0 -6000 strict replace force

scoreboard players add #rg_remelta_cluedo_mod switch.data 1
execute if score #rg_remelta_cluedo_mod switch.data matches 7 in switch:game run kill @e[type=item,x=10044,y=100,z=-5967,distance=..1000]
execute if score #rg_remelta_cluedo_mod switch.data matches 7 run scoreboard players add #rg_remelta_cluedo_y switch.data 1
execute if score #rg_remelta_cluedo_mod switch.data matches 7 run scoreboard players set #rg_remelta_cluedo_mod switch.data 0

kill @s

