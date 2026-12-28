
#> switch:maps/survival/nuketown/regeneration_on_marker
#
# @within	switch:maps/survival/nuketown/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_nuketown_y switch.data

execute if score #rg_nuketown_mod switch.data matches 0 at @s in switch:game run particle cloud -3998 ~0.5 8110 2 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 0 at @s run clone from minecraft:overworld -4000 ~ 8000 -3995 ~ 8220 to switch:game -4000 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 1 at @s in switch:game run particle cloud -3991 ~0.5 8110 3 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 1 at @s run clone from minecraft:overworld -3994 ~ 8000 -3988 ~ 8220 to switch:game -3994 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 2 at @s in switch:game run particle cloud -3985 ~0.5 8110 2 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 2 at @s run clone from minecraft:overworld -3987 ~ 8000 -3982 ~ 8220 to switch:game -3987 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 3 at @s in switch:game run particle cloud -3978 ~0.5 8110 3 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 3 at @s run clone from minecraft:overworld -3981 ~ 8000 -3975 ~ 8220 to switch:game -3981 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 4 at @s in switch:game run particle cloud -3972 ~0.5 8110 2 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 4 at @s run clone from minecraft:overworld -3974 ~ 8000 -3969 ~ 8220 to switch:game -3974 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 5 at @s in switch:game run particle cloud -3965 ~0.5 8110 3 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 5 at @s run clone from minecraft:overworld -3968 ~ 8000 -3962 ~ 8220 to switch:game -3968 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 6 at @s in switch:game run particle cloud -3959 ~0.5 8110 2 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 6 at @s run clone from minecraft:overworld -3961 ~ 8000 -3956 ~ 8220 to switch:game -3961 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 7 at @s in switch:game run particle cloud -3952 ~0.5 8110 3 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 7 at @s run clone from minecraft:overworld -3955 ~ 8000 -3949 ~ 8220 to switch:game -3955 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 8 at @s in switch:game run particle cloud -3946 ~0.5 8110 2 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 8 at @s run clone from minecraft:overworld -3948 ~ 8000 -3943 ~ 8220 to switch:game -3948 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 9 at @s in switch:game run particle cloud -3939 ~0.5 8110 3 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 9 at @s run clone from minecraft:overworld -3942 ~ 8000 -3936 ~ 8220 to switch:game -3942 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 10 at @s in switch:game run particle cloud -3933 ~0.5 8110 2 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 10 at @s run clone from minecraft:overworld -3935 ~ 8000 -3930 ~ 8220 to switch:game -3935 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 11 at @s in switch:game run particle cloud -3926 ~0.5 8110 3 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 11 at @s run clone from minecraft:overworld -3929 ~ 8000 -3923 ~ 8220 to switch:game -3929 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 12 at @s in switch:game run particle cloud -3920 ~0.5 8110 2 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 12 at @s run clone from minecraft:overworld -3922 ~ 8000 -3917 ~ 8220 to switch:game -3922 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 13 at @s in switch:game run particle cloud -3913 ~0.5 8110 3 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 13 at @s run clone from minecraft:overworld -3916 ~ 8000 -3910 ~ 8220 to switch:game -3916 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 14 at @s in switch:game run particle cloud -3907 ~0.5 8110 2 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 14 at @s run clone from minecraft:overworld -3909 ~ 8000 -3904 ~ 8220 to switch:game -3909 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 15 at @s in switch:game run particle cloud -3900 ~0.5 8110 3 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 15 at @s run clone from minecraft:overworld -3903 ~ 8000 -3897 ~ 8220 to switch:game -3903 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 16 at @s in switch:game run particle cloud -3894 ~0.5 8110 2 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 16 at @s run clone from minecraft:overworld -3896 ~ 8000 -3891 ~ 8220 to switch:game -3896 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 17 at @s in switch:game run particle cloud -3888 ~0.5 8110 2 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 17 at @s run clone from minecraft:overworld -3890 ~ 8000 -3885 ~ 8220 to switch:game -3890 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 18 at @s in switch:game run particle cloud -3881 ~0.5 8110 3 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 18 at @s run clone from minecraft:overworld -3884 ~ 8000 -3878 ~ 8220 to switch:game -3884 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 19 at @s in switch:game run particle cloud -3875 ~0.5 8110 2 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 19 at @s run clone from minecraft:overworld -3877 ~ 8000 -3872 ~ 8220 to switch:game -3877 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 20 at @s in switch:game run particle cloud -3868 ~0.5 8110 3 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 20 at @s run clone from minecraft:overworld -3871 ~ 8000 -3865 ~ 8220 to switch:game -3871 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 21 at @s in switch:game run particle cloud -3862 ~0.5 8110 2 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 21 at @s run clone from minecraft:overworld -3864 ~ 8000 -3859 ~ 8220 to switch:game -3864 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 22 at @s in switch:game run particle cloud -3855 ~0.5 8110 3 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 22 at @s run clone from minecraft:overworld -3858 ~ 8000 -3852 ~ 8220 to switch:game -3858 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 23 at @s in switch:game run particle cloud -3849 ~0.5 8110 2 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 23 at @s run clone from minecraft:overworld -3851 ~ 8000 -3846 ~ 8220 to switch:game -3851 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 24 at @s in switch:game run particle cloud -3842 ~0.5 8110 3 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 24 at @s run clone from minecraft:overworld -3845 ~ 8000 -3839 ~ 8220 to switch:game -3845 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 25 at @s in switch:game run particle cloud -3836 ~0.5 8110 2 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 25 at @s run clone from minecraft:overworld -3838 ~ 8000 -3833 ~ 8220 to switch:game -3838 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 26 at @s in switch:game run particle cloud -3829 ~0.5 8110 3 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 26 at @s run clone from minecraft:overworld -3832 ~ 8000 -3826 ~ 8220 to switch:game -3832 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 27 at @s in switch:game run particle cloud -3823 ~0.5 8110 2 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 27 at @s run clone from minecraft:overworld -3825 ~ 8000 -3820 ~ 8220 to switch:game -3825 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 28 at @s in switch:game run particle cloud -3816 ~0.5 8110 3 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 28 at @s run clone from minecraft:overworld -3819 ~ 8000 -3813 ~ 8220 to switch:game -3819 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 29 at @s in switch:game run particle cloud -3810 ~0.5 8110 2 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 29 at @s run clone from minecraft:overworld -3812 ~ 8000 -3807 ~ 8220 to switch:game -3812 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 30 at @s in switch:game run particle cloud -3803 ~0.5 8110 3 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 30 at @s run clone from minecraft:overworld -3806 ~ 8000 -3800 ~ 8220 to switch:game -3806 ~0 8000 strict replace force

execute if score #rg_nuketown_mod switch.data matches 31 at @s in switch:game run particle cloud -3796 ~0.5 8110 3 0 55 0 250 force
execute if score #rg_nuketown_mod switch.data matches 31 at @s run clone from minecraft:overworld -3799 ~ 8000 -3793 ~ 8220 to switch:game -3799 ~0 8000 strict replace force

scoreboard players add #rg_nuketown_mod switch.data 1
execute if score #rg_nuketown_mod switch.data matches 32 in switch:game run kill @e[type=item,x=-3896,y=100,z=8110,distance=..1000]
execute if score #rg_nuketown_mod switch.data matches 32 run scoreboard players add #rg_nuketown_y switch.data 1
execute if score #rg_nuketown_mod switch.data matches 32 run scoreboard players set #rg_nuketown_mod switch.data 0

kill @s

