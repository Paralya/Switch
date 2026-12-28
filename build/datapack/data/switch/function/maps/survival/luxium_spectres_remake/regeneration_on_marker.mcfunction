
#> switch:maps/survival/luxium_spectres_remake/regeneration_on_marker
#
# @within	switch:maps/survival/luxium_spectres_remake/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_luxium_spectres_remake_y switch.data

execute if score #rg_luxium_spectres_remake_mod switch.data matches 0 at @s in switch:game run particle cloud -9996 ~0.5 4053 4 0 26 0 250 force
execute if score #rg_luxium_spectres_remake_mod switch.data matches 0 at @s run clone from minecraft:overworld -10000 ~ 4000 -9991 ~ 4106 to switch:game -10000 ~0 4000 strict replace force

execute if score #rg_luxium_spectres_remake_mod switch.data matches 1 at @s in switch:game run particle cloud -9986 ~0.5 4053 4 0 26 0 250 force
execute if score #rg_luxium_spectres_remake_mod switch.data matches 1 at @s run clone from minecraft:overworld -9990 ~ 4000 -9982 ~ 4106 to switch:game -9990 ~0 4000 strict replace force

execute if score #rg_luxium_spectres_remake_mod switch.data matches 2 at @s in switch:game run particle cloud -9977 ~0.5 4053 4 0 26 0 250 force
execute if score #rg_luxium_spectres_remake_mod switch.data matches 2 at @s run clone from minecraft:overworld -9981 ~ 4000 -9972 ~ 4106 to switch:game -9981 ~0 4000 strict replace force

execute if score #rg_luxium_spectres_remake_mod switch.data matches 3 at @s in switch:game run particle cloud -9967 ~0.5 4053 4 0 26 0 250 force
execute if score #rg_luxium_spectres_remake_mod switch.data matches 3 at @s run clone from minecraft:overworld -9971 ~ 4000 -9962 ~ 4106 to switch:game -9971 ~0 4000 strict replace force

execute if score #rg_luxium_spectres_remake_mod switch.data matches 4 at @s in switch:game run particle cloud -9957 ~0.5 4053 4 0 26 0 250 force
execute if score #rg_luxium_spectres_remake_mod switch.data matches 4 at @s run clone from minecraft:overworld -9961 ~ 4000 -9953 ~ 4106 to switch:game -9961 ~0 4000 strict replace force

execute if score #rg_luxium_spectres_remake_mod switch.data matches 5 at @s in switch:game run particle cloud -9948 ~0.5 4053 4 0 26 0 250 force
execute if score #rg_luxium_spectres_remake_mod switch.data matches 5 at @s run clone from minecraft:overworld -9952 ~ 4000 -9943 ~ 4106 to switch:game -9952 ~0 4000 strict replace force

execute if score #rg_luxium_spectres_remake_mod switch.data matches 6 at @s in switch:game run particle cloud -9938 ~0.5 4053 4 0 26 0 250 force
execute if score #rg_luxium_spectres_remake_mod switch.data matches 6 at @s run clone from minecraft:overworld -9942 ~ 4000 -9934 ~ 4106 to switch:game -9942 ~0 4000 strict replace force

execute if score #rg_luxium_spectres_remake_mod switch.data matches 7 at @s in switch:game run particle cloud -9929 ~0.5 4053 4 0 26 0 250 force
execute if score #rg_luxium_spectres_remake_mod switch.data matches 7 at @s run clone from minecraft:overworld -9933 ~ 4000 -9924 ~ 4106 to switch:game -9933 ~0 4000 strict replace force

execute if score #rg_luxium_spectres_remake_mod switch.data matches 8 at @s in switch:game run particle cloud -9919 ~0.5 4053 4 0 26 0 250 force
execute if score #rg_luxium_spectres_remake_mod switch.data matches 8 at @s run clone from minecraft:overworld -9923 ~ 4000 -9914 ~ 4106 to switch:game -9923 ~0 4000 strict replace force

execute if score #rg_luxium_spectres_remake_mod switch.data matches 9 at @s in switch:game run particle cloud -9909 ~0.5 4053 4 0 26 0 250 force
execute if score #rg_luxium_spectres_remake_mod switch.data matches 9 at @s run clone from minecraft:overworld -9913 ~ 4000 -9905 ~ 4106 to switch:game -9913 ~0 4000 strict replace force

execute if score #rg_luxium_spectres_remake_mod switch.data matches 10 at @s in switch:game run particle cloud -9899 ~0.5 4053 5 0 26 0 250 force
execute if score #rg_luxium_spectres_remake_mod switch.data matches 10 at @s run clone from minecraft:overworld -9904 ~ 4000 -9894 ~ 4106 to switch:game -9904 ~0 4000 strict replace force

scoreboard players add #rg_luxium_spectres_remake_mod switch.data 1
execute if score #rg_luxium_spectres_remake_mod switch.data matches 11 in switch:game run kill @e[type=item,x=-9947,y=100,z=4053,distance=..1000]
execute if score #rg_luxium_spectres_remake_mod switch.data matches 11 run scoreboard players add #rg_luxium_spectres_remake_y switch.data 1
execute if score #rg_luxium_spectres_remake_mod switch.data matches 11 run scoreboard players set #rg_luxium_spectres_remake_mod switch.data 0

kill @s

