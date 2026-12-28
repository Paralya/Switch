
#> switch:maps/survival/even_old_japan/regeneration_on_marker
#
# @within	switch:maps/survival/even_old_japan/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_even_old_japan_y switch.data

execute if score #rg_even_old_japan_mod switch.data matches 0 at @s in switch:game run particle cloud 12004 ~0.5 -11950 4 0 25 0 250 force
execute if score #rg_even_old_japan_mod switch.data matches 0 at @s run clone from minecraft:overworld 12000 ~ -12000 12009 ~ -11900 to switch:game 12000 ~0 -12000 strict replace force

execute if score #rg_even_old_japan_mod switch.data matches 1 at @s in switch:game run particle cloud 12014 ~0.5 -11950 4 0 25 0 250 force
execute if score #rg_even_old_japan_mod switch.data matches 1 at @s run clone from minecraft:overworld 12010 ~ -12000 12019 ~ -11900 to switch:game 12010 ~0 -12000 strict replace force

execute if score #rg_even_old_japan_mod switch.data matches 2 at @s in switch:game run particle cloud 12024 ~0.5 -11950 4 0 25 0 250 force
execute if score #rg_even_old_japan_mod switch.data matches 2 at @s run clone from minecraft:overworld 12020 ~ -12000 12029 ~ -11900 to switch:game 12020 ~0 -12000 strict replace force

execute if score #rg_even_old_japan_mod switch.data matches 3 at @s in switch:game run particle cloud 12034 ~0.5 -11950 4 0 25 0 250 force
execute if score #rg_even_old_japan_mod switch.data matches 3 at @s run clone from minecraft:overworld 12030 ~ -12000 12039 ~ -11900 to switch:game 12030 ~0 -12000 strict replace force

execute if score #rg_even_old_japan_mod switch.data matches 4 at @s in switch:game run particle cloud 12044 ~0.5 -11950 4 0 25 0 250 force
execute if score #rg_even_old_japan_mod switch.data matches 4 at @s run clone from minecraft:overworld 12040 ~ -12000 12049 ~ -11900 to switch:game 12040 ~0 -12000 strict replace force

execute if score #rg_even_old_japan_mod switch.data matches 5 at @s in switch:game run particle cloud 12054 ~0.5 -11950 4 0 25 0 250 force
execute if score #rg_even_old_japan_mod switch.data matches 5 at @s run clone from minecraft:overworld 12050 ~ -12000 12059 ~ -11900 to switch:game 12050 ~0 -12000 strict replace force

execute if score #rg_even_old_japan_mod switch.data matches 6 at @s in switch:game run particle cloud 12064 ~0.5 -11950 4 0 25 0 250 force
execute if score #rg_even_old_japan_mod switch.data matches 6 at @s run clone from minecraft:overworld 12060 ~ -12000 12069 ~ -11900 to switch:game 12060 ~0 -12000 strict replace force

execute if score #rg_even_old_japan_mod switch.data matches 7 at @s in switch:game run particle cloud 12074 ~0.5 -11950 4 0 25 0 250 force
execute if score #rg_even_old_japan_mod switch.data matches 7 at @s run clone from minecraft:overworld 12070 ~ -12000 12079 ~ -11900 to switch:game 12070 ~0 -12000 strict replace force

execute if score #rg_even_old_japan_mod switch.data matches 8 at @s in switch:game run particle cloud 12084 ~0.5 -11950 4 0 25 0 250 force
execute if score #rg_even_old_japan_mod switch.data matches 8 at @s run clone from minecraft:overworld 12080 ~ -12000 12089 ~ -11900 to switch:game 12080 ~0 -12000 strict replace force

execute if score #rg_even_old_japan_mod switch.data matches 9 at @s in switch:game run particle cloud 12095 ~0.5 -11950 5 0 25 0 250 force
execute if score #rg_even_old_japan_mod switch.data matches 9 at @s run clone from minecraft:overworld 12090 ~ -12000 12100 ~ -11900 to switch:game 12090 ~0 -12000 strict replace force

scoreboard players add #rg_even_old_japan_mod switch.data 1
execute if score #rg_even_old_japan_mod switch.data matches 10 in switch:game run kill @e[type=item,x=12050,y=100,z=-11950,distance=..1000]
execute if score #rg_even_old_japan_mod switch.data matches 10 run scoreboard players add #rg_even_old_japan_y switch.data 1
execute if score #rg_even_old_japan_mod switch.data matches 10 run scoreboard players set #rg_even_old_japan_mod switch.data 0

kill @s

