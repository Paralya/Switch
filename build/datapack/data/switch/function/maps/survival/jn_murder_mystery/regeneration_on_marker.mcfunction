
#> switch:maps/survival/jn_murder_mystery/regeneration_on_marker
#
# @within	switch:maps/survival/jn_murder_mystery/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_jn_murder_mystery_y switch.data

execute if score #rg_jn_murder_mystery_mod switch.data matches 0 at @s in switch:game run particle cloud -3996 ~0.5 10061 4 0 30 0 250 force
execute if score #rg_jn_murder_mystery_mod switch.data matches 0 at @s run clone from minecraft:overworld -4000 ~ 10000 -3991 ~ 10123 to switch:game -4000 ~0 10000 strict replace force

execute if score #rg_jn_murder_mystery_mod switch.data matches 1 at @s in switch:game run particle cloud -3986 ~0.5 10061 4 0 30 0 250 force
execute if score #rg_jn_murder_mystery_mod switch.data matches 1 at @s run clone from minecraft:overworld -3990 ~ 10000 -3981 ~ 10123 to switch:game -3990 ~0 10000 strict replace force

execute if score #rg_jn_murder_mystery_mod switch.data matches 2 at @s in switch:game run particle cloud -3976 ~0.5 10061 4 0 30 0 250 force
execute if score #rg_jn_murder_mystery_mod switch.data matches 2 at @s run clone from minecraft:overworld -3980 ~ 10000 -3971 ~ 10123 to switch:game -3980 ~0 10000 strict replace force

execute if score #rg_jn_murder_mystery_mod switch.data matches 3 at @s in switch:game run particle cloud -3966 ~0.5 10061 4 0 30 0 250 force
execute if score #rg_jn_murder_mystery_mod switch.data matches 3 at @s run clone from minecraft:overworld -3970 ~ 10000 -3961 ~ 10123 to switch:game -3970 ~0 10000 strict replace force

execute if score #rg_jn_murder_mystery_mod switch.data matches 4 at @s in switch:game run particle cloud -3956 ~0.5 10061 4 0 30 0 250 force
execute if score #rg_jn_murder_mystery_mod switch.data matches 4 at @s run clone from minecraft:overworld -3960 ~ 10000 -3951 ~ 10123 to switch:game -3960 ~0 10000 strict replace force

execute if score #rg_jn_murder_mystery_mod switch.data matches 5 at @s in switch:game run particle cloud -3946 ~0.5 10061 4 0 30 0 250 force
execute if score #rg_jn_murder_mystery_mod switch.data matches 5 at @s run clone from minecraft:overworld -3950 ~ 10000 -3941 ~ 10123 to switch:game -3950 ~0 10000 strict replace force

execute if score #rg_jn_murder_mystery_mod switch.data matches 6 at @s in switch:game run particle cloud -3936 ~0.5 10061 4 0 30 0 250 force
execute if score #rg_jn_murder_mystery_mod switch.data matches 6 at @s run clone from minecraft:overworld -3940 ~ 10000 -3931 ~ 10123 to switch:game -3940 ~0 10000 strict replace force

execute if score #rg_jn_murder_mystery_mod switch.data matches 7 at @s in switch:game run particle cloud -3926 ~0.5 10061 4 0 30 0 250 force
execute if score #rg_jn_murder_mystery_mod switch.data matches 7 at @s run clone from minecraft:overworld -3930 ~ 10000 -3922 ~ 10123 to switch:game -3930 ~0 10000 strict replace force

execute if score #rg_jn_murder_mystery_mod switch.data matches 8 at @s in switch:game run particle cloud -3917 ~0.5 10061 4 0 30 0 250 force
execute if score #rg_jn_murder_mystery_mod switch.data matches 8 at @s run clone from minecraft:overworld -3921 ~ 10000 -3912 ~ 10123 to switch:game -3921 ~0 10000 strict replace force

execute if score #rg_jn_murder_mystery_mod switch.data matches 9 at @s in switch:game run particle cloud -3907 ~0.5 10061 4 0 30 0 250 force
execute if score #rg_jn_murder_mystery_mod switch.data matches 9 at @s run clone from minecraft:overworld -3911 ~ 10000 -3902 ~ 10123 to switch:game -3911 ~0 10000 strict replace force

execute if score #rg_jn_murder_mystery_mod switch.data matches 10 at @s in switch:game run particle cloud -3897 ~0.5 10061 4 0 30 0 250 force
execute if score #rg_jn_murder_mystery_mod switch.data matches 10 at @s run clone from minecraft:overworld -3901 ~ 10000 -3892 ~ 10123 to switch:game -3901 ~0 10000 strict replace force

execute if score #rg_jn_murder_mystery_mod switch.data matches 11 at @s in switch:game run particle cloud -3887 ~0.5 10061 4 0 30 0 250 force
execute if score #rg_jn_murder_mystery_mod switch.data matches 11 at @s run clone from minecraft:overworld -3891 ~ 10000 -3882 ~ 10123 to switch:game -3891 ~0 10000 strict replace force

execute if score #rg_jn_murder_mystery_mod switch.data matches 12 at @s in switch:game run particle cloud -3877 ~0.5 10061 4 0 30 0 250 force
execute if score #rg_jn_murder_mystery_mod switch.data matches 12 at @s run clone from minecraft:overworld -3881 ~ 10000 -3872 ~ 10123 to switch:game -3881 ~0 10000 strict replace force

execute if score #rg_jn_murder_mystery_mod switch.data matches 13 at @s in switch:game run particle cloud -3867 ~0.5 10061 4 0 30 0 250 force
execute if score #rg_jn_murder_mystery_mod switch.data matches 13 at @s run clone from minecraft:overworld -3871 ~ 10000 -3862 ~ 10123 to switch:game -3871 ~0 10000 strict replace force

execute if score #rg_jn_murder_mystery_mod switch.data matches 14 at @s in switch:game run particle cloud -3856 ~0.5 10061 5 0 30 0 250 force
execute if score #rg_jn_murder_mystery_mod switch.data matches 14 at @s run clone from minecraft:overworld -3861 ~ 10000 -3851 ~ 10123 to switch:game -3861 ~0 10000 strict replace force

scoreboard players add #rg_jn_murder_mystery_mod switch.data 1
execute if score #rg_jn_murder_mystery_mod switch.data matches 15 in switch:game run kill @e[type=item,x=-3925,y=100,z=10061,distance=..1000]
execute if score #rg_jn_murder_mystery_mod switch.data matches 15 run scoreboard players add #rg_jn_murder_mystery_y switch.data 1
execute if score #rg_jn_murder_mystery_mod switch.data matches 15 run scoreboard players set #rg_jn_murder_mystery_mod switch.data 0

kill @s

