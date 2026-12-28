
#> switch:maps/survival/eternal_void/regeneration_on_marker
#
# @within	switch:maps/survival/eternal_void/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_eternal_void_y switch.data

execute if score #rg_eternal_void_mod switch.data matches 0 at @s in switch:game run particle cloud 8004 ~0.5 -7950 4 0 25 0 250 force
execute if score #rg_eternal_void_mod switch.data matches 0 at @s run clone from minecraft:overworld 8000 ~ -8000 8009 ~ -7900 to switch:game 8000 ~0 -8000 strict replace force

execute if score #rg_eternal_void_mod switch.data matches 1 at @s in switch:game run particle cloud 8014 ~0.5 -7950 4 0 25 0 250 force
execute if score #rg_eternal_void_mod switch.data matches 1 at @s run clone from minecraft:overworld 8010 ~ -8000 8019 ~ -7900 to switch:game 8010 ~0 -8000 strict replace force

execute if score #rg_eternal_void_mod switch.data matches 2 at @s in switch:game run particle cloud 8024 ~0.5 -7950 4 0 25 0 250 force
execute if score #rg_eternal_void_mod switch.data matches 2 at @s run clone from minecraft:overworld 8020 ~ -8000 8029 ~ -7900 to switch:game 8020 ~0 -8000 strict replace force

execute if score #rg_eternal_void_mod switch.data matches 3 at @s in switch:game run particle cloud 8034 ~0.5 -7950 4 0 25 0 250 force
execute if score #rg_eternal_void_mod switch.data matches 3 at @s run clone from minecraft:overworld 8030 ~ -8000 8039 ~ -7900 to switch:game 8030 ~0 -8000 strict replace force

execute if score #rg_eternal_void_mod switch.data matches 4 at @s in switch:game run particle cloud 8044 ~0.5 -7950 4 0 25 0 250 force
execute if score #rg_eternal_void_mod switch.data matches 4 at @s run clone from minecraft:overworld 8040 ~ -8000 8049 ~ -7900 to switch:game 8040 ~0 -8000 strict replace force

execute if score #rg_eternal_void_mod switch.data matches 5 at @s in switch:game run particle cloud 8054 ~0.5 -7950 4 0 25 0 250 force
execute if score #rg_eternal_void_mod switch.data matches 5 at @s run clone from minecraft:overworld 8050 ~ -8000 8059 ~ -7900 to switch:game 8050 ~0 -8000 strict replace force

execute if score #rg_eternal_void_mod switch.data matches 6 at @s in switch:game run particle cloud 8064 ~0.5 -7950 4 0 25 0 250 force
execute if score #rg_eternal_void_mod switch.data matches 6 at @s run clone from minecraft:overworld 8060 ~ -8000 8069 ~ -7900 to switch:game 8060 ~0 -8000 strict replace force

execute if score #rg_eternal_void_mod switch.data matches 7 at @s in switch:game run particle cloud 8074 ~0.5 -7950 4 0 25 0 250 force
execute if score #rg_eternal_void_mod switch.data matches 7 at @s run clone from minecraft:overworld 8070 ~ -8000 8079 ~ -7900 to switch:game 8070 ~0 -8000 strict replace force

execute if score #rg_eternal_void_mod switch.data matches 8 at @s in switch:game run particle cloud 8084 ~0.5 -7950 4 0 25 0 250 force
execute if score #rg_eternal_void_mod switch.data matches 8 at @s run clone from minecraft:overworld 8080 ~ -8000 8089 ~ -7900 to switch:game 8080 ~0 -8000 strict replace force

execute if score #rg_eternal_void_mod switch.data matches 9 at @s in switch:game run particle cloud 8095 ~0.5 -7950 5 0 25 0 250 force
execute if score #rg_eternal_void_mod switch.data matches 9 at @s run clone from minecraft:overworld 8090 ~ -8000 8100 ~ -7900 to switch:game 8090 ~0 -8000 strict replace force

scoreboard players add #rg_eternal_void_mod switch.data 1
execute if score #rg_eternal_void_mod switch.data matches 10 in switch:game run kill @e[type=item,x=8050,y=100,z=-7950,distance=..1000]
execute if score #rg_eternal_void_mod switch.data matches 10 run scoreboard players add #rg_eternal_void_y switch.data 1
execute if score #rg_eternal_void_mod switch.data matches 10 run scoreboard players set #rg_eternal_void_mod switch.data 0

kill @s

