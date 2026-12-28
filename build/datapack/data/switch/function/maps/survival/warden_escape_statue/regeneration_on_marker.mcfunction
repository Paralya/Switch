
#> switch:maps/survival/warden_escape_statue/regeneration_on_marker
#
# @within	switch:maps/survival/warden_escape_statue/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_warden_escape_statue_y switch.data

execute if score #rg_warden_escape_statue_mod switch.data matches 0 at @s in switch:game run particle cloud 5 ~0.5 8053 5 0 26 0 250 force
execute if score #rg_warden_escape_statue_mod switch.data matches 0 at @s run clone from minecraft:overworld 0 ~ 8000 10 ~ 8106 to switch:game 0 ~0 8000 strict replace force

execute if score #rg_warden_escape_statue_mod switch.data matches 1 at @s in switch:game run particle cloud 16 ~0.5 8053 5 0 26 0 250 force
execute if score #rg_warden_escape_statue_mod switch.data matches 1 at @s run clone from minecraft:overworld 11 ~ 8000 22 ~ 8106 to switch:game 11 ~0 8000 strict replace force

execute if score #rg_warden_escape_statue_mod switch.data matches 2 at @s in switch:game run particle cloud 28 ~0.5 8053 5 0 26 0 250 force
execute if score #rg_warden_escape_statue_mod switch.data matches 2 at @s run clone from minecraft:overworld 23 ~ 8000 33 ~ 8106 to switch:game 23 ~0 8000 strict replace force

execute if score #rg_warden_escape_statue_mod switch.data matches 3 at @s in switch:game run particle cloud 39 ~0.5 8053 5 0 26 0 250 force
execute if score #rg_warden_escape_statue_mod switch.data matches 3 at @s run clone from minecraft:overworld 34 ~ 8000 45 ~ 8106 to switch:game 34 ~0 8000 strict replace force

execute if score #rg_warden_escape_statue_mod switch.data matches 4 at @s in switch:game run particle cloud 51 ~0.5 8053 5 0 26 0 250 force
execute if score #rg_warden_escape_statue_mod switch.data matches 4 at @s run clone from minecraft:overworld 46 ~ 8000 56 ~ 8106 to switch:game 46 ~0 8000 strict replace force

execute if score #rg_warden_escape_statue_mod switch.data matches 5 at @s in switch:game run particle cloud 62 ~0.5 8053 5 0 26 0 250 force
execute if score #rg_warden_escape_statue_mod switch.data matches 5 at @s run clone from minecraft:overworld 57 ~ 8000 67 ~ 8106 to switch:game 57 ~0 8000 strict replace force

execute if score #rg_warden_escape_statue_mod switch.data matches 6 at @s in switch:game run particle cloud 73 ~0.5 8053 5 0 26 0 250 force
execute if score #rg_warden_escape_statue_mod switch.data matches 6 at @s run clone from minecraft:overworld 68 ~ 8000 79 ~ 8106 to switch:game 68 ~0 8000 strict replace force

execute if score #rg_warden_escape_statue_mod switch.data matches 7 at @s in switch:game run particle cloud 85 ~0.5 8053 5 0 26 0 250 force
execute if score #rg_warden_escape_statue_mod switch.data matches 7 at @s run clone from minecraft:overworld 80 ~ 8000 90 ~ 8106 to switch:game 80 ~0 8000 strict replace force

execute if score #rg_warden_escape_statue_mod switch.data matches 8 at @s in switch:game run particle cloud 96 ~0.5 8053 5 0 26 0 250 force
execute if score #rg_warden_escape_statue_mod switch.data matches 8 at @s run clone from minecraft:overworld 91 ~ 8000 101 ~ 8106 to switch:game 91 ~0 8000 strict replace force

execute if score #rg_warden_escape_statue_mod switch.data matches 9 at @s in switch:game run particle cloud 107 ~0.5 8053 5 0 26 0 250 force
execute if score #rg_warden_escape_statue_mod switch.data matches 9 at @s run clone from minecraft:overworld 102 ~ 8000 113 ~ 8106 to switch:game 102 ~0 8000 strict replace force

execute if score #rg_warden_escape_statue_mod switch.data matches 10 at @s in switch:game run particle cloud 119 ~0.5 8053 5 0 26 0 250 force
execute if score #rg_warden_escape_statue_mod switch.data matches 10 at @s run clone from minecraft:overworld 114 ~ 8000 124 ~ 8106 to switch:game 114 ~0 8000 strict replace force

execute if score #rg_warden_escape_statue_mod switch.data matches 11 at @s in switch:game run particle cloud 130 ~0.5 8053 5 0 26 0 250 force
execute if score #rg_warden_escape_statue_mod switch.data matches 11 at @s run clone from minecraft:overworld 125 ~ 8000 136 ~ 8106 to switch:game 125 ~0 8000 strict replace force

execute if score #rg_warden_escape_statue_mod switch.data matches 12 at @s in switch:game run particle cloud 142 ~0.5 8053 5 0 26 0 250 force
execute if score #rg_warden_escape_statue_mod switch.data matches 12 at @s run clone from minecraft:overworld 137 ~ 8000 148 ~ 8106 to switch:game 137 ~0 8000 strict replace force

scoreboard players add #rg_warden_escape_statue_mod switch.data 1
execute if score #rg_warden_escape_statue_mod switch.data matches 13 in switch:game run kill @e[type=item,x=74,y=100,z=8053,distance=..1000]
execute if score #rg_warden_escape_statue_mod switch.data matches 13 run scoreboard players add #rg_warden_escape_statue_y switch.data 1
execute if score #rg_warden_escape_statue_mod switch.data matches 13 run scoreboard players set #rg_warden_escape_statue_mod switch.data 0

kill @s

