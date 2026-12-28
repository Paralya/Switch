
#> switch:maps/survival/yeti_in_panic/regeneration_on_marker
#
# @within	switch:maps/survival/yeti_in_panic/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_yeti_in_panic_y switch.data

execute if score #rg_yeti_in_panic_mod switch.data matches 0 at @s in switch:game run particle cloud 4005 ~0.5 -11965 5 0 17 0 250 force
execute if score #rg_yeti_in_panic_mod switch.data matches 0 at @s run clone from minecraft:overworld 4000 ~ -12000 4010 ~ -11930 to switch:game 4000 ~0 -12000 strict replace force

execute if score #rg_yeti_in_panic_mod switch.data matches 1 at @s in switch:game run particle cloud 4016 ~0.5 -11965 5 0 17 0 250 force
execute if score #rg_yeti_in_panic_mod switch.data matches 1 at @s run clone from minecraft:overworld 4011 ~ -12000 4021 ~ -11930 to switch:game 4011 ~0 -12000 strict replace force

execute if score #rg_yeti_in_panic_mod switch.data matches 2 at @s in switch:game run particle cloud 4027 ~0.5 -11965 5 0 17 0 250 force
execute if score #rg_yeti_in_panic_mod switch.data matches 2 at @s run clone from minecraft:overworld 4022 ~ -12000 4032 ~ -11930 to switch:game 4022 ~0 -12000 strict replace force

execute if score #rg_yeti_in_panic_mod switch.data matches 3 at @s in switch:game run particle cloud 4038 ~0.5 -11965 5 0 17 0 250 force
execute if score #rg_yeti_in_panic_mod switch.data matches 3 at @s run clone from minecraft:overworld 4033 ~ -12000 4043 ~ -11930 to switch:game 4033 ~0 -12000 strict replace force

execute if score #rg_yeti_in_panic_mod switch.data matches 4 at @s in switch:game run particle cloud 4049 ~0.5 -11965 5 0 17 0 250 force
execute if score #rg_yeti_in_panic_mod switch.data matches 4 at @s run clone from minecraft:overworld 4044 ~ -12000 4054 ~ -11930 to switch:game 4044 ~0 -12000 strict replace force

execute if score #rg_yeti_in_panic_mod switch.data matches 5 at @s in switch:game run particle cloud 4060 ~0.5 -11965 5 0 17 0 250 force
execute if score #rg_yeti_in_panic_mod switch.data matches 5 at @s run clone from minecraft:overworld 4055 ~ -12000 4065 ~ -11930 to switch:game 4055 ~0 -12000 strict replace force

execute if score #rg_yeti_in_panic_mod switch.data matches 6 at @s in switch:game run particle cloud 4071 ~0.5 -11965 5 0 17 0 250 force
execute if score #rg_yeti_in_panic_mod switch.data matches 6 at @s run clone from minecraft:overworld 4066 ~ -12000 4077 ~ -11930 to switch:game 4066 ~0 -12000 strict replace force

scoreboard players add #rg_yeti_in_panic_mod switch.data 1
execute if score #rg_yeti_in_panic_mod switch.data matches 7 in switch:game run kill @e[type=item,x=4038,y=100,z=-11965,distance=..1000]
execute if score #rg_yeti_in_panic_mod switch.data matches 7 run scoreboard players add #rg_yeti_in_panic_y switch.data 1
execute if score #rg_yeti_in_panic_mod switch.data matches 7 run scoreboard players set #rg_yeti_in_panic_mod switch.data 0

kill @s

