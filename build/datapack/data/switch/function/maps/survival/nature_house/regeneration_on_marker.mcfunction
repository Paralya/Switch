
#> switch:maps/survival/nature_house/regeneration_on_marker
#
# @within	switch:maps/survival/nature_house/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_nature_house_y switch.data

execute if score #rg_nature_house_mod switch.data matches 0 at @s in switch:game run particle cloud -7995 ~0.5 4034 5 0 17 0 250 force
execute if score #rg_nature_house_mod switch.data matches 0 at @s run clone from minecraft:overworld -8000 ~ 4000 -7990 ~ 4068 to switch:game -8000 ~0 4000 strict replace force

execute if score #rg_nature_house_mod switch.data matches 1 at @s in switch:game run particle cloud -7984 ~0.5 4034 5 0 17 0 250 force
execute if score #rg_nature_house_mod switch.data matches 1 at @s run clone from minecraft:overworld -7989 ~ 4000 -7978 ~ 4068 to switch:game -7989 ~0 4000 strict replace force

execute if score #rg_nature_house_mod switch.data matches 2 at @s in switch:game run particle cloud -7972 ~0.5 4034 5 0 17 0 250 force
execute if score #rg_nature_house_mod switch.data matches 2 at @s run clone from minecraft:overworld -7977 ~ 4000 -7967 ~ 4068 to switch:game -7977 ~0 4000 strict replace force

execute if score #rg_nature_house_mod switch.data matches 3 at @s in switch:game run particle cloud -7961 ~0.5 4034 5 0 17 0 250 force
execute if score #rg_nature_house_mod switch.data matches 3 at @s run clone from minecraft:overworld -7966 ~ 4000 -7956 ~ 4068 to switch:game -7966 ~0 4000 strict replace force

execute if score #rg_nature_house_mod switch.data matches 4 at @s in switch:game run particle cloud -7950 ~0.5 4034 5 0 17 0 250 force
execute if score #rg_nature_house_mod switch.data matches 4 at @s run clone from minecraft:overworld -7955 ~ 4000 -7944 ~ 4068 to switch:game -7955 ~0 4000 strict replace force

execute if score #rg_nature_house_mod switch.data matches 5 at @s in switch:game run particle cloud -7938 ~0.5 4034 5 0 17 0 250 force
execute if score #rg_nature_house_mod switch.data matches 5 at @s run clone from minecraft:overworld -7943 ~ 4000 -7932 ~ 4068 to switch:game -7943 ~0 4000 strict replace force

scoreboard players add #rg_nature_house_mod switch.data 1
execute if score #rg_nature_house_mod switch.data matches 6 in switch:game run kill @e[type=item,x=-7966,y=100,z=4034,distance=..1000]
execute if score #rg_nature_house_mod switch.data matches 6 run scoreboard players add #rg_nature_house_y switch.data 1
execute if score #rg_nature_house_mod switch.data matches 6 run scoreboard players set #rg_nature_house_mod switch.data 0

kill @s

