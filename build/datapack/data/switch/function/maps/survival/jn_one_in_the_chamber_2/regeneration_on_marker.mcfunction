
#> switch:maps/survival/jn_one_in_the_chamber_2/regeneration_on_marker
#
# @within	switch:maps/survival/jn_one_in_the_chamber_2/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_jn_one_in_the_chamber_2_y switch.data

execute if score #rg_jn_one_in_the_chamber_2_mod switch.data matches 0 at @s in switch:game run particle cloud -9995 ~0.5 8050 5 0 25 0 250 force
execute if score #rg_jn_one_in_the_chamber_2_mod switch.data matches 0 at @s run clone from minecraft:overworld -10000 ~ 8000 -9989 ~ 8100 to switch:game -10000 ~0 8000 strict replace force

execute if score #rg_jn_one_in_the_chamber_2_mod switch.data matches 1 at @s in switch:game run particle cloud -9983 ~0.5 8050 5 0 25 0 250 force
execute if score #rg_jn_one_in_the_chamber_2_mod switch.data matches 1 at @s run clone from minecraft:overworld -9988 ~ 8000 -9978 ~ 8100 to switch:game -9988 ~0 8000 strict replace force

execute if score #rg_jn_one_in_the_chamber_2_mod switch.data matches 2 at @s in switch:game run particle cloud -9972 ~0.5 8050 5 0 25 0 250 force
execute if score #rg_jn_one_in_the_chamber_2_mod switch.data matches 2 at @s run clone from minecraft:overworld -9977 ~ 8000 -9966 ~ 8100 to switch:game -9977 ~0 8000 strict replace force

execute if score #rg_jn_one_in_the_chamber_2_mod switch.data matches 3 at @s in switch:game run particle cloud -9960 ~0.5 8050 5 0 25 0 250 force
execute if score #rg_jn_one_in_the_chamber_2_mod switch.data matches 3 at @s run clone from minecraft:overworld -9965 ~ 8000 -9954 ~ 8100 to switch:game -9965 ~0 8000 strict replace force

execute if score #rg_jn_one_in_the_chamber_2_mod switch.data matches 4 at @s in switch:game run particle cloud -9948 ~0.5 8050 5 0 25 0 250 force
execute if score #rg_jn_one_in_the_chamber_2_mod switch.data matches 4 at @s run clone from minecraft:overworld -9953 ~ 8000 -9943 ~ 8100 to switch:game -9953 ~0 8000 strict replace force

execute if score #rg_jn_one_in_the_chamber_2_mod switch.data matches 5 at @s in switch:game run particle cloud -9937 ~0.5 8050 5 0 25 0 250 force
execute if score #rg_jn_one_in_the_chamber_2_mod switch.data matches 5 at @s run clone from minecraft:overworld -9942 ~ 8000 -9931 ~ 8100 to switch:game -9942 ~0 8000 strict replace force

execute if score #rg_jn_one_in_the_chamber_2_mod switch.data matches 6 at @s in switch:game run particle cloud -9925 ~0.5 8050 5 0 25 0 250 force
execute if score #rg_jn_one_in_the_chamber_2_mod switch.data matches 6 at @s run clone from minecraft:overworld -9930 ~ 8000 -9919 ~ 8100 to switch:game -9930 ~0 8000 strict replace force

execute if score #rg_jn_one_in_the_chamber_2_mod switch.data matches 7 at @s in switch:game run particle cloud -9913 ~0.5 8050 5 0 25 0 250 force
execute if score #rg_jn_one_in_the_chamber_2_mod switch.data matches 7 at @s run clone from minecraft:overworld -9918 ~ 8000 -9908 ~ 8100 to switch:game -9918 ~0 8000 strict replace force

execute if score #rg_jn_one_in_the_chamber_2_mod switch.data matches 8 at @s in switch:game run particle cloud -9902 ~0.5 8050 5 0 25 0 250 force
execute if score #rg_jn_one_in_the_chamber_2_mod switch.data matches 8 at @s run clone from minecraft:overworld -9907 ~ 8000 -9896 ~ 8100 to switch:game -9907 ~0 8000 strict replace force

execute if score #rg_jn_one_in_the_chamber_2_mod switch.data matches 9 at @s in switch:game run particle cloud -9890 ~0.5 8050 5 0 25 0 250 force
execute if score #rg_jn_one_in_the_chamber_2_mod switch.data matches 9 at @s run clone from minecraft:overworld -9895 ~ 8000 -9884 ~ 8100 to switch:game -9895 ~0 8000 strict replace force

execute if score #rg_jn_one_in_the_chamber_2_mod switch.data matches 10 at @s in switch:game run particle cloud -9878 ~0.5 8050 5 0 25 0 250 force
execute if score #rg_jn_one_in_the_chamber_2_mod switch.data matches 10 at @s run clone from minecraft:overworld -9883 ~ 8000 -9873 ~ 8100 to switch:game -9883 ~0 8000 strict replace force

execute if score #rg_jn_one_in_the_chamber_2_mod switch.data matches 11 at @s in switch:game run particle cloud -9866 ~0.5 8050 6 0 25 0 250 force
execute if score #rg_jn_one_in_the_chamber_2_mod switch.data matches 11 at @s run clone from minecraft:overworld -9872 ~ 8000 -9860 ~ 8100 to switch:game -9872 ~0 8000 strict replace force

scoreboard players add #rg_jn_one_in_the_chamber_2_mod switch.data 1
execute if score #rg_jn_one_in_the_chamber_2_mod switch.data matches 12 in switch:game run kill @e[type=item,x=-9930,y=100,z=8050,distance=..1000]
execute if score #rg_jn_one_in_the_chamber_2_mod switch.data matches 12 run scoreboard players add #rg_jn_one_in_the_chamber_2_y switch.data 1
execute if score #rg_jn_one_in_the_chamber_2_mod switch.data matches 12 run scoreboard players set #rg_jn_one_in_the_chamber_2_mod switch.data 0

kill @s

