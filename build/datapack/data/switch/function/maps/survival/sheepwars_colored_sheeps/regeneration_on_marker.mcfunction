
#> switch:maps/survival/sheepwars_colored_sheeps/regeneration_on_marker
#
# @within	switch:maps/survival/sheepwars_colored_sheeps/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_sheepwars_colored_sheeps_y switch.data

execute if score #rg_sheepwars_colored_sheeps_mod switch.data matches 0 at @s in switch:game run particle cloud -3996 ~0.5 -11947 4 0 26 0 250 force
execute if score #rg_sheepwars_colored_sheeps_mod switch.data matches 0 at @s run clone from minecraft:overworld -4000 ~ -12000 -3991 ~ -11894 to switch:game -4000 ~0 -12000 strict replace force

execute if score #rg_sheepwars_colored_sheeps_mod switch.data matches 1 at @s in switch:game run particle cloud -3986 ~0.5 -11947 4 0 26 0 250 force
execute if score #rg_sheepwars_colored_sheeps_mod switch.data matches 1 at @s run clone from minecraft:overworld -3990 ~ -12000 -3982 ~ -11894 to switch:game -3990 ~0 -12000 strict replace force

execute if score #rg_sheepwars_colored_sheeps_mod switch.data matches 2 at @s in switch:game run particle cloud -3977 ~0.5 -11947 4 0 26 0 250 force
execute if score #rg_sheepwars_colored_sheeps_mod switch.data matches 2 at @s run clone from minecraft:overworld -3981 ~ -12000 -3972 ~ -11894 to switch:game -3981 ~0 -12000 strict replace force

execute if score #rg_sheepwars_colored_sheeps_mod switch.data matches 3 at @s in switch:game run particle cloud -3967 ~0.5 -11947 4 0 26 0 250 force
execute if score #rg_sheepwars_colored_sheeps_mod switch.data matches 3 at @s run clone from minecraft:overworld -3971 ~ -12000 -3962 ~ -11894 to switch:game -3971 ~0 -12000 strict replace force

execute if score #rg_sheepwars_colored_sheeps_mod switch.data matches 4 at @s in switch:game run particle cloud -3957 ~0.5 -11947 4 0 26 0 250 force
execute if score #rg_sheepwars_colored_sheeps_mod switch.data matches 4 at @s run clone from minecraft:overworld -3961 ~ -12000 -3952 ~ -11894 to switch:game -3961 ~0 -12000 strict replace force

execute if score #rg_sheepwars_colored_sheeps_mod switch.data matches 5 at @s in switch:game run particle cloud -3947 ~0.5 -11947 4 0 26 0 250 force
execute if score #rg_sheepwars_colored_sheeps_mod switch.data matches 5 at @s run clone from minecraft:overworld -3951 ~ -12000 -3943 ~ -11894 to switch:game -3951 ~0 -12000 strict replace force

execute if score #rg_sheepwars_colored_sheeps_mod switch.data matches 6 at @s in switch:game run particle cloud -3938 ~0.5 -11947 4 0 26 0 250 force
execute if score #rg_sheepwars_colored_sheeps_mod switch.data matches 6 at @s run clone from minecraft:overworld -3942 ~ -12000 -3933 ~ -11894 to switch:game -3942 ~0 -12000 strict replace force

execute if score #rg_sheepwars_colored_sheeps_mod switch.data matches 7 at @s in switch:game run particle cloud -3928 ~0.5 -11947 4 0 26 0 250 force
execute if score #rg_sheepwars_colored_sheeps_mod switch.data matches 7 at @s run clone from minecraft:overworld -3932 ~ -12000 -3923 ~ -11894 to switch:game -3932 ~0 -12000 strict replace force

execute if score #rg_sheepwars_colored_sheeps_mod switch.data matches 8 at @s in switch:game run particle cloud -3918 ~0.5 -11947 4 0 26 0 250 force
execute if score #rg_sheepwars_colored_sheeps_mod switch.data matches 8 at @s run clone from minecraft:overworld -3922 ~ -12000 -3913 ~ -11894 to switch:game -3922 ~0 -12000 strict replace force

execute if score #rg_sheepwars_colored_sheeps_mod switch.data matches 9 at @s in switch:game run particle cloud -3908 ~0.5 -11947 4 0 26 0 250 force
execute if score #rg_sheepwars_colored_sheeps_mod switch.data matches 9 at @s run clone from minecraft:overworld -3912 ~ -12000 -3904 ~ -11894 to switch:game -3912 ~0 -12000 strict replace force

execute if score #rg_sheepwars_colored_sheeps_mod switch.data matches 10 at @s in switch:game run particle cloud -3898 ~0.5 -11947 5 0 26 0 250 force
execute if score #rg_sheepwars_colored_sheeps_mod switch.data matches 10 at @s run clone from minecraft:overworld -3903 ~ -12000 -3893 ~ -11894 to switch:game -3903 ~0 -12000 strict replace force

scoreboard players add #rg_sheepwars_colored_sheeps_mod switch.data 1
execute if score #rg_sheepwars_colored_sheeps_mod switch.data matches 11 in switch:game run kill @e[type=item,x=-3946,y=100,z=-11947,distance=..1000]
execute if score #rg_sheepwars_colored_sheeps_mod switch.data matches 11 run scoreboard players add #rg_sheepwars_colored_sheeps_y switch.data 1
execute if score #rg_sheepwars_colored_sheeps_mod switch.data matches 11 run scoreboard players set #rg_sheepwars_colored_sheeps_mod switch.data 0

kill @s

