
#> switch:maps/survival/jn_one_in_the_chamber_1/regeneration_on_marker
#
# @within	switch:maps/survival/jn_one_in_the_chamber_1/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_jn_one_in_the_chamber_1_y switch.data

execute if score #rg_jn_one_in_the_chamber_1_mod switch.data matches 0 at @s in switch:game run particle cloud -9996 ~0.5 10060 4 0 30 0 250 force
execute if score #rg_jn_one_in_the_chamber_1_mod switch.data matches 0 at @s run clone from minecraft:overworld -10000 ~ 10000 -9992 ~ 10120 to switch:game -10000 ~0 10000 strict replace force

execute if score #rg_jn_one_in_the_chamber_1_mod switch.data matches 1 at @s in switch:game run particle cloud -9988 ~0.5 10060 3 0 30 0 250 force
execute if score #rg_jn_one_in_the_chamber_1_mod switch.data matches 1 at @s run clone from minecraft:overworld -9991 ~ 10000 -9984 ~ 10120 to switch:game -9991 ~0 10000 strict replace force

execute if score #rg_jn_one_in_the_chamber_1_mod switch.data matches 2 at @s in switch:game run particle cloud -9979 ~0.5 10060 4 0 30 0 250 force
execute if score #rg_jn_one_in_the_chamber_1_mod switch.data matches 2 at @s run clone from minecraft:overworld -9983 ~ 10000 -9975 ~ 10120 to switch:game -9983 ~0 10000 strict replace force

execute if score #rg_jn_one_in_the_chamber_1_mod switch.data matches 3 at @s in switch:game run particle cloud -9970 ~0.5 10060 4 0 30 0 250 force
execute if score #rg_jn_one_in_the_chamber_1_mod switch.data matches 3 at @s run clone from minecraft:overworld -9974 ~ 10000 -9966 ~ 10120 to switch:game -9974 ~0 10000 strict replace force

execute if score #rg_jn_one_in_the_chamber_1_mod switch.data matches 4 at @s in switch:game run particle cloud -9962 ~0.5 10060 3 0 30 0 250 force
execute if score #rg_jn_one_in_the_chamber_1_mod switch.data matches 4 at @s run clone from minecraft:overworld -9965 ~ 10000 -9958 ~ 10120 to switch:game -9965 ~0 10000 strict replace force

execute if score #rg_jn_one_in_the_chamber_1_mod switch.data matches 5 at @s in switch:game run particle cloud -9953 ~0.5 10060 4 0 30 0 250 force
execute if score #rg_jn_one_in_the_chamber_1_mod switch.data matches 5 at @s run clone from minecraft:overworld -9957 ~ 10000 -9949 ~ 10120 to switch:game -9957 ~0 10000 strict replace force

execute if score #rg_jn_one_in_the_chamber_1_mod switch.data matches 6 at @s in switch:game run particle cloud -9944 ~0.5 10060 4 0 30 0 250 force
execute if score #rg_jn_one_in_the_chamber_1_mod switch.data matches 6 at @s run clone from minecraft:overworld -9948 ~ 10000 -9940 ~ 10120 to switch:game -9948 ~0 10000 strict replace force

execute if score #rg_jn_one_in_the_chamber_1_mod switch.data matches 7 at @s in switch:game run particle cloud -9936 ~0.5 10060 3 0 30 0 250 force
execute if score #rg_jn_one_in_the_chamber_1_mod switch.data matches 7 at @s run clone from minecraft:overworld -9939 ~ 10000 -9932 ~ 10120 to switch:game -9939 ~0 10000 strict replace force

execute if score #rg_jn_one_in_the_chamber_1_mod switch.data matches 8 at @s in switch:game run particle cloud -9927 ~0.5 10060 4 0 30 0 250 force
execute if score #rg_jn_one_in_the_chamber_1_mod switch.data matches 8 at @s run clone from minecraft:overworld -9931 ~ 10000 -9922 ~ 10120 to switch:game -9931 ~0 10000 strict replace force

scoreboard players add #rg_jn_one_in_the_chamber_1_mod switch.data 1
execute if score #rg_jn_one_in_the_chamber_1_mod switch.data matches 9 in switch:game run kill @e[type=item,x=-9961,y=100,z=10060,distance=..1000]
execute if score #rg_jn_one_in_the_chamber_1_mod switch.data matches 9 run scoreboard players add #rg_jn_one_in_the_chamber_1_y switch.data 1
execute if score #rg_jn_one_in_the_chamber_1_mod switch.data matches 9 run scoreboard players set #rg_jn_one_in_the_chamber_1_mod switch.data 0

kill @s

