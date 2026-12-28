
#> switch:maps/survival/survival_boat/regeneration_on_marker
#
# @within	switch:maps/survival/survival_boat/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_survival_boat_y switch.data

execute if score #rg_survival_boat_mod switch.data matches 0 at @s in switch:game run particle cloud -7996 ~0.5 6051 4 0 25 0 250 force
execute if score #rg_survival_boat_mod switch.data matches 0 at @s run clone from minecraft:overworld -8000 ~ 6000 -7991 ~ 6102 to switch:game -8000 ~0 6000 strict replace force

execute if score #rg_survival_boat_mod switch.data matches 1 at @s in switch:game run particle cloud -7985 ~0.5 6051 5 0 25 0 250 force
execute if score #rg_survival_boat_mod switch.data matches 1 at @s run clone from minecraft:overworld -7990 ~ 6000 -7980 ~ 6102 to switch:game -7990 ~0 6000 strict replace force

execute if score #rg_survival_boat_mod switch.data matches 2 at @s in switch:game run particle cloud -7974 ~0.5 6051 5 0 25 0 250 force
execute if score #rg_survival_boat_mod switch.data matches 2 at @s run clone from minecraft:overworld -7979 ~ 6000 -7969 ~ 6102 to switch:game -7979 ~0 6000 strict replace force

execute if score #rg_survival_boat_mod switch.data matches 3 at @s in switch:game run particle cloud -7964 ~0.5 6051 4 0 25 0 250 force
execute if score #rg_survival_boat_mod switch.data matches 3 at @s run clone from minecraft:overworld -7968 ~ 6000 -7959 ~ 6102 to switch:game -7968 ~0 6000 strict replace force

execute if score #rg_survival_boat_mod switch.data matches 4 at @s in switch:game run particle cloud -7954 ~0.5 6051 4 0 25 0 250 force
execute if score #rg_survival_boat_mod switch.data matches 4 at @s run clone from minecraft:overworld -7958 ~ 6000 -7949 ~ 6102 to switch:game -7958 ~0 6000 strict replace force

execute if score #rg_survival_boat_mod switch.data matches 5 at @s in switch:game run particle cloud -7943 ~0.5 6051 5 0 25 0 250 force
execute if score #rg_survival_boat_mod switch.data matches 5 at @s run clone from minecraft:overworld -7948 ~ 6000 -7938 ~ 6102 to switch:game -7948 ~0 6000 strict replace force

execute if score #rg_survival_boat_mod switch.data matches 6 at @s in switch:game run particle cloud -7932 ~0.5 6051 5 0 25 0 250 force
execute if score #rg_survival_boat_mod switch.data matches 6 at @s run clone from minecraft:overworld -7937 ~ 6000 -7927 ~ 6102 to switch:game -7937 ~0 6000 strict replace force

execute if score #rg_survival_boat_mod switch.data matches 7 at @s in switch:game run particle cloud -7922 ~0.5 6051 4 0 25 0 250 force
execute if score #rg_survival_boat_mod switch.data matches 7 at @s run clone from minecraft:overworld -7926 ~ 6000 -7917 ~ 6102 to switch:game -7926 ~0 6000 strict replace force

execute if score #rg_survival_boat_mod switch.data matches 8 at @s in switch:game run particle cloud -7912 ~0.5 6051 4 0 25 0 250 force
execute if score #rg_survival_boat_mod switch.data matches 8 at @s run clone from minecraft:overworld -7916 ~ 6000 -7907 ~ 6102 to switch:game -7916 ~0 6000 strict replace force

execute if score #rg_survival_boat_mod switch.data matches 9 at @s in switch:game run particle cloud -7901 ~0.5 6051 5 0 25 0 250 force
execute if score #rg_survival_boat_mod switch.data matches 9 at @s run clone from minecraft:overworld -7906 ~ 6000 -7896 ~ 6102 to switch:game -7906 ~0 6000 strict replace force

execute if score #rg_survival_boat_mod switch.data matches 10 at @s in switch:game run particle cloud -7890 ~0.5 6051 5 0 25 0 250 force
execute if score #rg_survival_boat_mod switch.data matches 10 at @s run clone from minecraft:overworld -7895 ~ 6000 -7885 ~ 6102 to switch:game -7895 ~0 6000 strict replace force

execute if score #rg_survival_boat_mod switch.data matches 11 at @s in switch:game run particle cloud -7879 ~0.5 6051 5 0 25 0 250 force
execute if score #rg_survival_boat_mod switch.data matches 11 at @s run clone from minecraft:overworld -7884 ~ 6000 -7874 ~ 6102 to switch:game -7884 ~0 6000 strict replace force

scoreboard players add #rg_survival_boat_mod switch.data 1
execute if score #rg_survival_boat_mod switch.data matches 12 in switch:game run kill @e[type=item,x=-7937,y=100,z=6051,distance=..1000]
execute if score #rg_survival_boat_mod switch.data matches 12 run scoreboard players add #rg_survival_boat_y switch.data 1
execute if score #rg_survival_boat_mod switch.data matches 12 run scoreboard players set #rg_survival_boat_mod switch.data 0

kill @s

