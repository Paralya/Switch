
#> switch:maps/survival/pillars_of_fortune/regeneration_on_marker
#
# @within	switch:maps/survival/pillars_of_fortune/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_pillars_of_fortune_y switch.data

execute if score #rg_pillars_of_fortune_mod switch.data matches 0 at @s in switch:game run particle cloud 10004 ~0.5 -11950 4 0 25 0 250 force
execute if score #rg_pillars_of_fortune_mod switch.data matches 0 at @s run clone from minecraft:overworld 10000 ~ -12000 10009 ~ -11900 to switch:game 10000 ~0 -12000 strict replace force

execute if score #rg_pillars_of_fortune_mod switch.data matches 1 at @s in switch:game run particle cloud 10014 ~0.5 -11950 4 0 25 0 250 force
execute if score #rg_pillars_of_fortune_mod switch.data matches 1 at @s run clone from minecraft:overworld 10010 ~ -12000 10019 ~ -11900 to switch:game 10010 ~0 -12000 strict replace force

execute if score #rg_pillars_of_fortune_mod switch.data matches 2 at @s in switch:game run particle cloud 10024 ~0.5 -11950 4 0 25 0 250 force
execute if score #rg_pillars_of_fortune_mod switch.data matches 2 at @s run clone from minecraft:overworld 10020 ~ -12000 10029 ~ -11900 to switch:game 10020 ~0 -12000 strict replace force

execute if score #rg_pillars_of_fortune_mod switch.data matches 3 at @s in switch:game run particle cloud 10034 ~0.5 -11950 4 0 25 0 250 force
execute if score #rg_pillars_of_fortune_mod switch.data matches 3 at @s run clone from minecraft:overworld 10030 ~ -12000 10039 ~ -11900 to switch:game 10030 ~0 -12000 strict replace force

execute if score #rg_pillars_of_fortune_mod switch.data matches 4 at @s in switch:game run particle cloud 10044 ~0.5 -11950 4 0 25 0 250 force
execute if score #rg_pillars_of_fortune_mod switch.data matches 4 at @s run clone from minecraft:overworld 10040 ~ -12000 10049 ~ -11900 to switch:game 10040 ~0 -12000 strict replace force

execute if score #rg_pillars_of_fortune_mod switch.data matches 5 at @s in switch:game run particle cloud 10054 ~0.5 -11950 4 0 25 0 250 force
execute if score #rg_pillars_of_fortune_mod switch.data matches 5 at @s run clone from minecraft:overworld 10050 ~ -12000 10059 ~ -11900 to switch:game 10050 ~0 -12000 strict replace force

execute if score #rg_pillars_of_fortune_mod switch.data matches 6 at @s in switch:game run particle cloud 10064 ~0.5 -11950 4 0 25 0 250 force
execute if score #rg_pillars_of_fortune_mod switch.data matches 6 at @s run clone from minecraft:overworld 10060 ~ -12000 10069 ~ -11900 to switch:game 10060 ~0 -12000 strict replace force

execute if score #rg_pillars_of_fortune_mod switch.data matches 7 at @s in switch:game run particle cloud 10074 ~0.5 -11950 4 0 25 0 250 force
execute if score #rg_pillars_of_fortune_mod switch.data matches 7 at @s run clone from minecraft:overworld 10070 ~ -12000 10079 ~ -11900 to switch:game 10070 ~0 -12000 strict replace force

execute if score #rg_pillars_of_fortune_mod switch.data matches 8 at @s in switch:game run particle cloud 10084 ~0.5 -11950 4 0 25 0 250 force
execute if score #rg_pillars_of_fortune_mod switch.data matches 8 at @s run clone from minecraft:overworld 10080 ~ -12000 10089 ~ -11900 to switch:game 10080 ~0 -12000 strict replace force

execute if score #rg_pillars_of_fortune_mod switch.data matches 9 at @s in switch:game run particle cloud 10095 ~0.5 -11950 5 0 25 0 250 force
execute if score #rg_pillars_of_fortune_mod switch.data matches 9 at @s run clone from minecraft:overworld 10090 ~ -12000 10100 ~ -11900 to switch:game 10090 ~0 -12000 strict replace force

scoreboard players add #rg_pillars_of_fortune_mod switch.data 1
execute if score #rg_pillars_of_fortune_mod switch.data matches 10 in switch:game run kill @e[type=item,x=10050,y=100,z=-11950,distance=..1000]
execute if score #rg_pillars_of_fortune_mod switch.data matches 10 run scoreboard players add #rg_pillars_of_fortune_y switch.data 1
execute if score #rg_pillars_of_fortune_mod switch.data matches 10 run scoreboard players set #rg_pillars_of_fortune_mod switch.data 0

kill @s

