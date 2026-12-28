
#> switch:maps/survival/laser_game/regeneration_on_marker
#
# @within	switch:maps/survival/laser_game/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_laser_game_y switch.data

execute if score #rg_laser_game_mod switch.data matches 0 at @s in switch:game run particle cloud 2004 ~0.5 -1974 4 0 13 0 250 force
execute if score #rg_laser_game_mod switch.data matches 0 at @s run clone from minecraft:overworld 2000 ~ -2000 2009 ~ -1948 to switch:game 2000 ~0 -2000 strict replace force

execute if score #rg_laser_game_mod switch.data matches 1 at @s in switch:game run particle cloud 2015 ~0.5 -1974 5 0 13 0 250 force
execute if score #rg_laser_game_mod switch.data matches 1 at @s run clone from minecraft:overworld 2010 ~ -2000 2020 ~ -1948 to switch:game 2010 ~0 -2000 strict replace force

execute if score #rg_laser_game_mod switch.data matches 2 at @s in switch:game run particle cloud 2025 ~0.5 -1974 4 0 13 0 250 force
execute if score #rg_laser_game_mod switch.data matches 2 at @s run clone from minecraft:overworld 2021 ~ -2000 2030 ~ -1948 to switch:game 2021 ~0 -2000 strict replace force

execute if score #rg_laser_game_mod switch.data matches 3 at @s in switch:game run particle cloud 2036 ~0.5 -1974 5 0 13 0 250 force
execute if score #rg_laser_game_mod switch.data matches 3 at @s run clone from minecraft:overworld 2031 ~ -2000 2041 ~ -1948 to switch:game 2031 ~0 -2000 strict replace force

execute if score #rg_laser_game_mod switch.data matches 4 at @s in switch:game run particle cloud 2047 ~0.5 -1974 5 0 13 0 250 force
execute if score #rg_laser_game_mod switch.data matches 4 at @s run clone from minecraft:overworld 2042 ~ -2000 2052 ~ -1948 to switch:game 2042 ~0 -2000 strict replace force

scoreboard players add #rg_laser_game_mod switch.data 1
execute if score #rg_laser_game_mod switch.data matches 5 in switch:game run kill @e[type=item,x=2026,y=100,z=-1974,distance=..1000]
execute if score #rg_laser_game_mod switch.data matches 5 run scoreboard players add #rg_laser_game_y switch.data 1
execute if score #rg_laser_game_mod switch.data matches 5 run scoreboard players set #rg_laser_game_mod switch.data 0

kill @s

