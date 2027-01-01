
#> switch:maps/survival/sos_ouistiti/regeneration_on_marker
#
# @within	switch:maps/survival/sos_ouistiti/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_sos_ouistiti_y switch.data

execute if score #rg_sos_ouistiti_mod switch.data matches 0 at @s in switch:game run particle cloud 12003 ~0.5 -3979 3 0 10 0 250 force
execute if score #rg_sos_ouistiti_mod switch.data matches 0 at @s run clone from minecraft:overworld 12000 ~ -4000 12007 ~ -3957 to switch:game 12000 ~0 -4000 strict replace force

execute if score #rg_sos_ouistiti_mod switch.data matches 1 at @s in switch:game run particle cloud 12012 ~0.5 -3979 4 0 10 0 250 force
execute if score #rg_sos_ouistiti_mod switch.data matches 1 at @s run clone from minecraft:overworld 12008 ~ -4000 12016 ~ -3957 to switch:game 12008 ~0 -4000 strict replace force

execute if score #rg_sos_ouistiti_mod switch.data matches 2 at @s in switch:game run particle cloud 12020 ~0.5 -3979 3 0 10 0 250 force
execute if score #rg_sos_ouistiti_mod switch.data matches 2 at @s run clone from minecraft:overworld 12017 ~ -4000 12024 ~ -3957 to switch:game 12017 ~0 -4000 strict replace force

execute if score #rg_sos_ouistiti_mod switch.data matches 3 at @s in switch:game run particle cloud 12029 ~0.5 -3979 4 0 10 0 250 force
execute if score #rg_sos_ouistiti_mod switch.data matches 3 at @s run clone from minecraft:overworld 12025 ~ -4000 12033 ~ -3957 to switch:game 12025 ~0 -4000 strict replace force

execute if score #rg_sos_ouistiti_mod switch.data matches 4 at @s in switch:game run particle cloud 12038 ~0.5 -3979 4 0 10 0 250 force
execute if score #rg_sos_ouistiti_mod switch.data matches 4 at @s run clone from minecraft:overworld 12034 ~ -4000 12042 ~ -3957 to switch:game 12034 ~0 -4000 strict replace force

scoreboard players add #rg_sos_ouistiti_mod switch.data 1
execute if score #rg_sos_ouistiti_mod switch.data matches 5 in switch:game run kill @e[type=item,x=12021,y=100,z=-3978,distance=..1000]
execute if score #rg_sos_ouistiti_mod switch.data matches 5 run scoreboard players add #rg_sos_ouistiti_y switch.data 1
execute if score #rg_sos_ouistiti_mod switch.data matches 5 run scoreboard players set #rg_sos_ouistiti_mod switch.data 0

kill @s

