
#> switch:maps/survival/pitch_creep_1/regeneration_on_marker
#
# @within	switch:maps/survival/pitch_creep_1/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_pitch_creep_1_y switch.data

execute if score #rg_pitch_creep_1_mod switch.data matches 0 at @s in switch:game run particle cloud -3997 ~0.5 -3980 3 0 10 0 250 force
execute if score #rg_pitch_creep_1_mod switch.data matches 0 at @s run clone from minecraft:overworld -4000 ~ -4000 -3993 ~ -3960 to switch:game -4000 ~0 -4000 strict replace force

execute if score #rg_pitch_creep_1_mod switch.data matches 1 at @s in switch:game run particle cloud -3989 ~0.5 -3980 3 0 10 0 250 force
execute if score #rg_pitch_creep_1_mod switch.data matches 1 at @s run clone from minecraft:overworld -3992 ~ -4000 -3985 ~ -3960 to switch:game -3992 ~0 -4000 strict replace force

execute if score #rg_pitch_creep_1_mod switch.data matches 2 at @s in switch:game run particle cloud -3981 ~0.5 -3980 3 0 10 0 250 force
execute if score #rg_pitch_creep_1_mod switch.data matches 2 at @s run clone from minecraft:overworld -3984 ~ -4000 -3977 ~ -3960 to switch:game -3984 ~0 -4000 strict replace force

execute if score #rg_pitch_creep_1_mod switch.data matches 3 at @s in switch:game run particle cloud -3973 ~0.5 -3980 3 0 10 0 250 force
execute if score #rg_pitch_creep_1_mod switch.data matches 3 at @s run clone from minecraft:overworld -3976 ~ -4000 -3969 ~ -3960 to switch:game -3976 ~0 -4000 strict replace force

execute if score #rg_pitch_creep_1_mod switch.data matches 4 at @s in switch:game run particle cloud -3964 ~0.5 -3980 4 0 10 0 250 force
execute if score #rg_pitch_creep_1_mod switch.data matches 4 at @s run clone from minecraft:overworld -3968 ~ -4000 -3960 ~ -3960 to switch:game -3968 ~0 -4000 strict replace force

scoreboard players add #rg_pitch_creep_1_mod switch.data 1
execute if score #rg_pitch_creep_1_mod switch.data matches 5 in switch:game run kill @e[type=item,x=-3980,y=100,z=-3980,distance=..1000]
execute if score #rg_pitch_creep_1_mod switch.data matches 5 run scoreboard players add #rg_pitch_creep_1_y switch.data 1
execute if score #rg_pitch_creep_1_mod switch.data matches 5 run scoreboard players set #rg_pitch_creep_1_mod switch.data 0

kill @s

