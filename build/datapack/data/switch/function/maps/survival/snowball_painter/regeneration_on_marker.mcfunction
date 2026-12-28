
#> switch:maps/survival/snowball_painter/regeneration_on_marker
#
# @within	switch:maps/survival/snowball_painter/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_snowball_painter_y switch.data

execute if score #rg_snowball_painter_mod switch.data matches 0 at @s in switch:game run particle cloud 8004 ~0.5 -9979 4 0 10 0 250 force
execute if score #rg_snowball_painter_mod switch.data matches 0 at @s run clone from minecraft:overworld 8000 ~ -10000 8008 ~ -9958 to switch:game 8000 ~0 -10000 strict replace force

execute if score #rg_snowball_painter_mod switch.data matches 1 at @s in switch:game run particle cloud 8012 ~0.5 -9979 3 0 10 0 250 force
execute if score #rg_snowball_painter_mod switch.data matches 1 at @s run clone from minecraft:overworld 8009 ~ -10000 8016 ~ -9958 to switch:game 8009 ~0 -10000 strict replace force

execute if score #rg_snowball_painter_mod switch.data matches 2 at @s in switch:game run particle cloud 8021 ~0.5 -9979 4 0 10 0 250 force
execute if score #rg_snowball_painter_mod switch.data matches 2 at @s run clone from minecraft:overworld 8017 ~ -10000 8025 ~ -9958 to switch:game 8017 ~0 -10000 strict replace force

execute if score #rg_snowball_painter_mod switch.data matches 3 at @s in switch:game run particle cloud 8029 ~0.5 -9979 3 0 10 0 250 force
execute if score #rg_snowball_painter_mod switch.data matches 3 at @s run clone from minecraft:overworld 8026 ~ -10000 8033 ~ -9958 to switch:game 8026 ~0 -10000 strict replace force

execute if score #rg_snowball_painter_mod switch.data matches 4 at @s in switch:game run particle cloud 8038 ~0.5 -9979 4 0 10 0 250 force
execute if score #rg_snowball_painter_mod switch.data matches 4 at @s run clone from minecraft:overworld 8034 ~ -10000 8043 ~ -9958 to switch:game 8034 ~0 -10000 strict replace force

scoreboard players add #rg_snowball_painter_mod switch.data 1
execute if score #rg_snowball_painter_mod switch.data matches 5 in switch:game run kill @e[type=item,x=8021,y=100,z=-9979,distance=..1000]
execute if score #rg_snowball_painter_mod switch.data matches 5 run scoreboard players add #rg_snowball_painter_y switch.data 1
execute if score #rg_snowball_painter_mod switch.data matches 5 run scoreboard players set #rg_snowball_painter_mod switch.data 0

kill @s

