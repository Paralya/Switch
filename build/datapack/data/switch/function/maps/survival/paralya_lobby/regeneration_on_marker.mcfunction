
#> switch:maps/survival/paralya_lobby/regeneration_on_marker
#
# @within	switch:maps/survival/paralya_lobby/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_paralya_lobby_y switch.data

execute if score #rg_paralya_lobby_mod switch.data matches 0 at @s in switch:game run particle cloud -9997 ~0.5 -5900 3 0 50 0 250 force
execute if score #rg_paralya_lobby_mod switch.data matches 0 at @s run clone from minecraft:overworld -10000 ~ -6000 -9994 ~ -5800 to switch:game -10000 ~0 -6000 strict replace force

execute if score #rg_paralya_lobby_mod switch.data matches 1 at @s in switch:game run particle cloud -9990 ~0.5 -5900 3 0 50 0 250 force
execute if score #rg_paralya_lobby_mod switch.data matches 1 at @s run clone from minecraft:overworld -9993 ~ -6000 -9987 ~ -5800 to switch:game -9993 ~0 -6000 strict replace force

execute if score #rg_paralya_lobby_mod switch.data matches 2 at @s in switch:game run particle cloud -9983 ~0.5 -5900 3 0 50 0 250 force
execute if score #rg_paralya_lobby_mod switch.data matches 2 at @s run clone from minecraft:overworld -9986 ~ -6000 -9980 ~ -5800 to switch:game -9986 ~0 -6000 strict replace force

execute if score #rg_paralya_lobby_mod switch.data matches 3 at @s in switch:game run particle cloud -9976 ~0.5 -5900 3 0 50 0 250 force
execute if score #rg_paralya_lobby_mod switch.data matches 3 at @s run clone from minecraft:overworld -9979 ~ -6000 -9973 ~ -5800 to switch:game -9979 ~0 -6000 strict replace force

execute if score #rg_paralya_lobby_mod switch.data matches 4 at @s in switch:game run particle cloud -9970 ~0.5 -5900 2 0 50 0 250 force
execute if score #rg_paralya_lobby_mod switch.data matches 4 at @s run clone from minecraft:overworld -9972 ~ -6000 -9967 ~ -5800 to switch:game -9972 ~0 -6000 strict replace force

execute if score #rg_paralya_lobby_mod switch.data matches 5 at @s in switch:game run particle cloud -9963 ~0.5 -5900 3 0 50 0 250 force
execute if score #rg_paralya_lobby_mod switch.data matches 5 at @s run clone from minecraft:overworld -9966 ~ -6000 -9960 ~ -5800 to switch:game -9966 ~0 -6000 strict replace force

execute if score #rg_paralya_lobby_mod switch.data matches 6 at @s in switch:game run particle cloud -9956 ~0.5 -5900 3 0 50 0 250 force
execute if score #rg_paralya_lobby_mod switch.data matches 6 at @s run clone from minecraft:overworld -9959 ~ -6000 -9953 ~ -5800 to switch:game -9959 ~0 -6000 strict replace force

execute if score #rg_paralya_lobby_mod switch.data matches 7 at @s in switch:game run particle cloud -9949 ~0.5 -5900 3 0 50 0 250 force
execute if score #rg_paralya_lobby_mod switch.data matches 7 at @s run clone from minecraft:overworld -9952 ~ -6000 -9946 ~ -5800 to switch:game -9952 ~0 -6000 strict replace force

execute if score #rg_paralya_lobby_mod switch.data matches 8 at @s in switch:game run particle cloud -9942 ~0.5 -5900 3 0 50 0 250 force
execute if score #rg_paralya_lobby_mod switch.data matches 8 at @s run clone from minecraft:overworld -9945 ~ -6000 -9939 ~ -5800 to switch:game -9945 ~0 -6000 strict replace force

execute if score #rg_paralya_lobby_mod switch.data matches 9 at @s in switch:game run particle cloud -9935 ~0.5 -5900 3 0 50 0 250 force
execute if score #rg_paralya_lobby_mod switch.data matches 9 at @s run clone from minecraft:overworld -9938 ~ -6000 -9932 ~ -5800 to switch:game -9938 ~0 -6000 strict replace force

execute if score #rg_paralya_lobby_mod switch.data matches 10 at @s in switch:game run particle cloud -9928 ~0.5 -5900 3 0 50 0 250 force
execute if score #rg_paralya_lobby_mod switch.data matches 10 at @s run clone from minecraft:overworld -9931 ~ -6000 -9925 ~ -5800 to switch:game -9931 ~0 -6000 strict replace force

execute if score #rg_paralya_lobby_mod switch.data matches 11 at @s in switch:game run particle cloud -9921 ~0.5 -5900 3 0 50 0 250 force
execute if score #rg_paralya_lobby_mod switch.data matches 11 at @s run clone from minecraft:overworld -9924 ~ -6000 -9918 ~ -5800 to switch:game -9924 ~0 -6000 strict replace force

execute if score #rg_paralya_lobby_mod switch.data matches 12 at @s in switch:game run particle cloud -9914 ~0.5 -5900 3 0 50 0 250 force
execute if score #rg_paralya_lobby_mod switch.data matches 12 at @s run clone from minecraft:overworld -9917 ~ -6000 -9911 ~ -5800 to switch:game -9917 ~0 -6000 strict replace force

execute if score #rg_paralya_lobby_mod switch.data matches 13 at @s in switch:game run particle cloud -9907 ~0.5 -5900 3 0 50 0 250 force
execute if score #rg_paralya_lobby_mod switch.data matches 13 at @s run clone from minecraft:overworld -9910 ~ -6000 -9904 ~ -5800 to switch:game -9910 ~0 -6000 strict replace force

execute if score #rg_paralya_lobby_mod switch.data matches 14 at @s in switch:game run particle cloud -9901 ~0.5 -5900 2 0 50 0 250 force
execute if score #rg_paralya_lobby_mod switch.data matches 14 at @s run clone from minecraft:overworld -9903 ~ -6000 -9898 ~ -5800 to switch:game -9903 ~0 -6000 strict replace force

execute if score #rg_paralya_lobby_mod switch.data matches 15 at @s in switch:game run particle cloud -9894 ~0.5 -5900 3 0 50 0 250 force
execute if score #rg_paralya_lobby_mod switch.data matches 15 at @s run clone from minecraft:overworld -9897 ~ -6000 -9891 ~ -5800 to switch:game -9897 ~0 -6000 strict replace force

execute if score #rg_paralya_lobby_mod switch.data matches 16 at @s in switch:game run particle cloud -9887 ~0.5 -5900 3 0 50 0 250 force
execute if score #rg_paralya_lobby_mod switch.data matches 16 at @s run clone from minecraft:overworld -9890 ~ -6000 -9884 ~ -5800 to switch:game -9890 ~0 -6000 strict replace force

execute if score #rg_paralya_lobby_mod switch.data matches 17 at @s in switch:game run particle cloud -9880 ~0.5 -5900 3 0 50 0 250 force
execute if score #rg_paralya_lobby_mod switch.data matches 17 at @s run clone from minecraft:overworld -9883 ~ -6000 -9877 ~ -5800 to switch:game -9883 ~0 -6000 strict replace force

execute if score #rg_paralya_lobby_mod switch.data matches 18 at @s in switch:game run particle cloud -9873 ~0.5 -5900 3 0 50 0 250 force
execute if score #rg_paralya_lobby_mod switch.data matches 18 at @s run clone from minecraft:overworld -9876 ~ -6000 -9870 ~ -5800 to switch:game -9876 ~0 -6000 strict replace force

execute if score #rg_paralya_lobby_mod switch.data matches 19 at @s in switch:game run particle cloud -9866 ~0.5 -5900 3 0 50 0 250 force
execute if score #rg_paralya_lobby_mod switch.data matches 19 at @s run clone from minecraft:overworld -9869 ~ -6000 -9863 ~ -5800 to switch:game -9869 ~0 -6000 strict replace force

execute if score #rg_paralya_lobby_mod switch.data matches 20 at @s in switch:game run particle cloud -9859 ~0.5 -5900 3 0 50 0 250 force
execute if score #rg_paralya_lobby_mod switch.data matches 20 at @s run clone from minecraft:overworld -9862 ~ -6000 -9856 ~ -5800 to switch:game -9862 ~0 -6000 strict replace force

execute if score #rg_paralya_lobby_mod switch.data matches 21 at @s in switch:game run particle cloud -9852 ~0.5 -5900 3 0 50 0 250 force
execute if score #rg_paralya_lobby_mod switch.data matches 21 at @s run clone from minecraft:overworld -9855 ~ -6000 -9849 ~ -5800 to switch:game -9855 ~0 -6000 strict replace force

execute if score #rg_paralya_lobby_mod switch.data matches 22 at @s in switch:game run particle cloud -9845 ~0.5 -5900 3 0 50 0 250 force
execute if score #rg_paralya_lobby_mod switch.data matches 22 at @s run clone from minecraft:overworld -9848 ~ -6000 -9842 ~ -5800 to switch:game -9848 ~0 -6000 strict replace force

execute if score #rg_paralya_lobby_mod switch.data matches 23 at @s in switch:game run particle cloud -9838 ~0.5 -5900 3 0 50 0 250 force
execute if score #rg_paralya_lobby_mod switch.data matches 23 at @s run clone from minecraft:overworld -9841 ~ -6000 -9835 ~ -5800 to switch:game -9841 ~0 -6000 strict replace force

execute if score #rg_paralya_lobby_mod switch.data matches 24 at @s in switch:game run particle cloud -9832 ~0.5 -5900 2 0 50 0 250 force
execute if score #rg_paralya_lobby_mod switch.data matches 24 at @s run clone from minecraft:overworld -9834 ~ -6000 -9829 ~ -5800 to switch:game -9834 ~0 -6000 strict replace force

execute if score #rg_paralya_lobby_mod switch.data matches 25 at @s in switch:game run particle cloud -9825 ~0.5 -5900 3 0 50 0 250 force
execute if score #rg_paralya_lobby_mod switch.data matches 25 at @s run clone from minecraft:overworld -9828 ~ -6000 -9822 ~ -5800 to switch:game -9828 ~0 -6000 strict replace force

execute if score #rg_paralya_lobby_mod switch.data matches 26 at @s in switch:game run particle cloud -9818 ~0.5 -5900 3 0 50 0 250 force
execute if score #rg_paralya_lobby_mod switch.data matches 26 at @s run clone from minecraft:overworld -9821 ~ -6000 -9815 ~ -5800 to switch:game -9821 ~0 -6000 strict replace force

execute if score #rg_paralya_lobby_mod switch.data matches 27 at @s in switch:game run particle cloud -9811 ~0.5 -5900 3 0 50 0 250 force
execute if score #rg_paralya_lobby_mod switch.data matches 27 at @s run clone from minecraft:overworld -9814 ~ -6000 -9808 ~ -5800 to switch:game -9814 ~0 -6000 strict replace force

execute if score #rg_paralya_lobby_mod switch.data matches 28 at @s in switch:game run particle cloud -9804 ~0.5 -5900 3 0 50 0 250 force
execute if score #rg_paralya_lobby_mod switch.data matches 28 at @s run clone from minecraft:overworld -9807 ~ -6000 -9800 ~ -5800 to switch:game -9807 ~0 -6000 strict replace force

scoreboard players add #rg_paralya_lobby_mod switch.data 1
execute if score #rg_paralya_lobby_mod switch.data matches 29 in switch:game run kill @e[type=item,x=-9900,y=100,z=-5900,distance=..1000]
execute if score #rg_paralya_lobby_mod switch.data matches 29 run scoreboard players add #rg_paralya_lobby_y switch.data 1
execute if score #rg_paralya_lobby_mod switch.data matches 29 run scoreboard players set #rg_paralya_lobby_mod switch.data 0

kill @s

