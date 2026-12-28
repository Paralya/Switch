
#> switch:maps/survival/jn_sakura_pvpbox/regeneration_on_marker
#
# @within	switch:maps/survival/jn_sakura_pvpbox/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_jn_sakura_pvpbox_y switch.data

execute if score #rg_jn_sakura_pvpbox_mod switch.data matches 0 at @s in switch:game run particle cloud -5996 ~0.5 10050 4 0 25 0 250 force
execute if score #rg_jn_sakura_pvpbox_mod switch.data matches 0 at @s run clone from minecraft:overworld -6000 ~ 10000 -5991 ~ 10100 to switch:game -6000 ~0 10000 strict replace force

execute if score #rg_jn_sakura_pvpbox_mod switch.data matches 1 at @s in switch:game run particle cloud -5986 ~0.5 10050 4 0 25 0 250 force
execute if score #rg_jn_sakura_pvpbox_mod switch.data matches 1 at @s run clone from minecraft:overworld -5990 ~ 10000 -5981 ~ 10100 to switch:game -5990 ~0 10000 strict replace force

execute if score #rg_jn_sakura_pvpbox_mod switch.data matches 2 at @s in switch:game run particle cloud -5976 ~0.5 10050 4 0 25 0 250 force
execute if score #rg_jn_sakura_pvpbox_mod switch.data matches 2 at @s run clone from minecraft:overworld -5980 ~ 10000 -5971 ~ 10100 to switch:game -5980 ~0 10000 strict replace force

execute if score #rg_jn_sakura_pvpbox_mod switch.data matches 3 at @s in switch:game run particle cloud -5966 ~0.5 10050 4 0 25 0 250 force
execute if score #rg_jn_sakura_pvpbox_mod switch.data matches 3 at @s run clone from minecraft:overworld -5970 ~ 10000 -5961 ~ 10100 to switch:game -5970 ~0 10000 strict replace force

execute if score #rg_jn_sakura_pvpbox_mod switch.data matches 4 at @s in switch:game run particle cloud -5956 ~0.5 10050 4 0 25 0 250 force
execute if score #rg_jn_sakura_pvpbox_mod switch.data matches 4 at @s run clone from minecraft:overworld -5960 ~ 10000 -5951 ~ 10100 to switch:game -5960 ~0 10000 strict replace force

execute if score #rg_jn_sakura_pvpbox_mod switch.data matches 5 at @s in switch:game run particle cloud -5946 ~0.5 10050 4 0 25 0 250 force
execute if score #rg_jn_sakura_pvpbox_mod switch.data matches 5 at @s run clone from minecraft:overworld -5950 ~ 10000 -5941 ~ 10100 to switch:game -5950 ~0 10000 strict replace force

execute if score #rg_jn_sakura_pvpbox_mod switch.data matches 6 at @s in switch:game run particle cloud -5936 ~0.5 10050 4 0 25 0 250 force
execute if score #rg_jn_sakura_pvpbox_mod switch.data matches 6 at @s run clone from minecraft:overworld -5940 ~ 10000 -5931 ~ 10100 to switch:game -5940 ~0 10000 strict replace force

execute if score #rg_jn_sakura_pvpbox_mod switch.data matches 7 at @s in switch:game run particle cloud -5926 ~0.5 10050 4 0 25 0 250 force
execute if score #rg_jn_sakura_pvpbox_mod switch.data matches 7 at @s run clone from minecraft:overworld -5930 ~ 10000 -5921 ~ 10100 to switch:game -5930 ~0 10000 strict replace force

execute if score #rg_jn_sakura_pvpbox_mod switch.data matches 8 at @s in switch:game run particle cloud -5916 ~0.5 10050 4 0 25 0 250 force
execute if score #rg_jn_sakura_pvpbox_mod switch.data matches 8 at @s run clone from minecraft:overworld -5920 ~ 10000 -5911 ~ 10100 to switch:game -5920 ~0 10000 strict replace force

execute if score #rg_jn_sakura_pvpbox_mod switch.data matches 9 at @s in switch:game run particle cloud -5905 ~0.5 10050 5 0 25 0 250 force
execute if score #rg_jn_sakura_pvpbox_mod switch.data matches 9 at @s run clone from minecraft:overworld -5910 ~ 10000 -5900 ~ 10100 to switch:game -5910 ~0 10000 strict replace force

scoreboard players add #rg_jn_sakura_pvpbox_mod switch.data 1
execute if score #rg_jn_sakura_pvpbox_mod switch.data matches 10 in switch:game run kill @e[type=item,x=-5950,y=100,z=10050,distance=..1000]
execute if score #rg_jn_sakura_pvpbox_mod switch.data matches 10 run scoreboard players add #rg_jn_sakura_pvpbox_y switch.data 1
execute if score #rg_jn_sakura_pvpbox_mod switch.data matches 10 run scoreboard players set #rg_jn_sakura_pvpbox_mod switch.data 0

kill @s

