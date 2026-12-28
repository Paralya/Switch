
#> switch:maps/survival/snow_travel/regeneration_on_marker
#
# @within	switch:maps/survival/snow_travel/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_snow_travel_y switch.data

execute if score #rg_snow_travel_mod switch.data matches 0 at @s in switch:game run particle cloud -5997 ~0.5 -3898 3 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 0 at @s run clone from minecraft:overworld -6000 ~ -4000 -5994 ~ -3795 to switch:game -6000 ~0 -4000 strict replace force

execute if score #rg_snow_travel_mod switch.data matches 1 at @s in switch:game run particle cloud -5990 ~0.5 -3898 3 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 1 at @s run clone from minecraft:overworld -5993 ~ -4000 -5987 ~ -3795 to switch:game -5993 ~0 -4000 strict replace force

execute if score #rg_snow_travel_mod switch.data matches 2 at @s in switch:game run particle cloud -5983 ~0.5 -3898 3 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 2 at @s run clone from minecraft:overworld -5986 ~ -4000 -5980 ~ -3795 to switch:game -5986 ~0 -4000 strict replace force

execute if score #rg_snow_travel_mod switch.data matches 3 at @s in switch:game run particle cloud -5976 ~0.5 -3898 3 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 3 at @s run clone from minecraft:overworld -5979 ~ -4000 -5973 ~ -3795 to switch:game -5979 ~0 -4000 strict replace force

execute if score #rg_snow_travel_mod switch.data matches 4 at @s in switch:game run particle cloud -5970 ~0.5 -3898 2 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 4 at @s run clone from minecraft:overworld -5972 ~ -4000 -5967 ~ -3795 to switch:game -5972 ~0 -4000 strict replace force

execute if score #rg_snow_travel_mod switch.data matches 5 at @s in switch:game run particle cloud -5963 ~0.5 -3898 3 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 5 at @s run clone from minecraft:overworld -5966 ~ -4000 -5960 ~ -3795 to switch:game -5966 ~0 -4000 strict replace force

execute if score #rg_snow_travel_mod switch.data matches 6 at @s in switch:game run particle cloud -5956 ~0.5 -3898 3 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 6 at @s run clone from minecraft:overworld -5959 ~ -4000 -5953 ~ -3795 to switch:game -5959 ~0 -4000 strict replace force

execute if score #rg_snow_travel_mod switch.data matches 7 at @s in switch:game run particle cloud -5949 ~0.5 -3898 3 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 7 at @s run clone from minecraft:overworld -5952 ~ -4000 -5946 ~ -3795 to switch:game -5952 ~0 -4000 strict replace force

execute if score #rg_snow_travel_mod switch.data matches 8 at @s in switch:game run particle cloud -5942 ~0.5 -3898 3 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 8 at @s run clone from minecraft:overworld -5945 ~ -4000 -5939 ~ -3795 to switch:game -5945 ~0 -4000 strict replace force

execute if score #rg_snow_travel_mod switch.data matches 9 at @s in switch:game run particle cloud -5935 ~0.5 -3898 3 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 9 at @s run clone from minecraft:overworld -5938 ~ -4000 -5932 ~ -3795 to switch:game -5938 ~0 -4000 strict replace force

execute if score #rg_snow_travel_mod switch.data matches 10 at @s in switch:game run particle cloud -5928 ~0.5 -3898 3 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 10 at @s run clone from minecraft:overworld -5931 ~ -4000 -5925 ~ -3795 to switch:game -5931 ~0 -4000 strict replace force

execute if score #rg_snow_travel_mod switch.data matches 11 at @s in switch:game run particle cloud -5921 ~0.5 -3898 3 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 11 at @s run clone from minecraft:overworld -5924 ~ -4000 -5918 ~ -3795 to switch:game -5924 ~0 -4000 strict replace force

execute if score #rg_snow_travel_mod switch.data matches 12 at @s in switch:game run particle cloud -5914 ~0.5 -3898 3 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 12 at @s run clone from minecraft:overworld -5917 ~ -4000 -5911 ~ -3795 to switch:game -5917 ~0 -4000 strict replace force

execute if score #rg_snow_travel_mod switch.data matches 13 at @s in switch:game run particle cloud -5907 ~0.5 -3898 3 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 13 at @s run clone from minecraft:overworld -5910 ~ -4000 -5904 ~ -3795 to switch:game -5910 ~0 -4000 strict replace force

execute if score #rg_snow_travel_mod switch.data matches 14 at @s in switch:game run particle cloud -5900 ~0.5 -3898 3 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 14 at @s run clone from minecraft:overworld -5903 ~ -4000 -5897 ~ -3795 to switch:game -5903 ~0 -4000 strict replace force

execute if score #rg_snow_travel_mod switch.data matches 15 at @s in switch:game run particle cloud -5894 ~0.5 -3898 2 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 15 at @s run clone from minecraft:overworld -5896 ~ -4000 -5891 ~ -3795 to switch:game -5896 ~0 -4000 strict replace force

execute if score #rg_snow_travel_mod switch.data matches 16 at @s in switch:game run particle cloud -5887 ~0.5 -3898 3 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 16 at @s run clone from minecraft:overworld -5890 ~ -4000 -5884 ~ -3795 to switch:game -5890 ~0 -4000 strict replace force

execute if score #rg_snow_travel_mod switch.data matches 17 at @s in switch:game run particle cloud -5880 ~0.5 -3898 3 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 17 at @s run clone from minecraft:overworld -5883 ~ -4000 -5877 ~ -3795 to switch:game -5883 ~0 -4000 strict replace force

execute if score #rg_snow_travel_mod switch.data matches 18 at @s in switch:game run particle cloud -5873 ~0.5 -3898 3 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 18 at @s run clone from minecraft:overworld -5876 ~ -4000 -5870 ~ -3795 to switch:game -5876 ~0 -4000 strict replace force

execute if score #rg_snow_travel_mod switch.data matches 19 at @s in switch:game run particle cloud -5866 ~0.5 -3898 3 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 19 at @s run clone from minecraft:overworld -5869 ~ -4000 -5863 ~ -3795 to switch:game -5869 ~0 -4000 strict replace force

execute if score #rg_snow_travel_mod switch.data matches 20 at @s in switch:game run particle cloud -5859 ~0.5 -3898 3 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 20 at @s run clone from minecraft:overworld -5862 ~ -4000 -5856 ~ -3795 to switch:game -5862 ~0 -4000 strict replace force

execute if score #rg_snow_travel_mod switch.data matches 21 at @s in switch:game run particle cloud -5852 ~0.5 -3898 3 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 21 at @s run clone from minecraft:overworld -5855 ~ -4000 -5849 ~ -3795 to switch:game -5855 ~0 -4000 strict replace force

execute if score #rg_snow_travel_mod switch.data matches 22 at @s in switch:game run particle cloud -5845 ~0.5 -3898 3 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 22 at @s run clone from minecraft:overworld -5848 ~ -4000 -5842 ~ -3795 to switch:game -5848 ~0 -4000 strict replace force

execute if score #rg_snow_travel_mod switch.data matches 23 at @s in switch:game run particle cloud -5838 ~0.5 -3898 3 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 23 at @s run clone from minecraft:overworld -5841 ~ -4000 -5835 ~ -3795 to switch:game -5841 ~0 -4000 strict replace force

execute if score #rg_snow_travel_mod switch.data matches 24 at @s in switch:game run particle cloud -5832 ~0.5 -3898 2 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 24 at @s run clone from minecraft:overworld -5834 ~ -4000 -5829 ~ -3795 to switch:game -5834 ~0 -4000 strict replace force

execute if score #rg_snow_travel_mod switch.data matches 25 at @s in switch:game run particle cloud -5825 ~0.5 -3898 3 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 25 at @s run clone from minecraft:overworld -5828 ~ -4000 -5822 ~ -3795 to switch:game -5828 ~0 -4000 strict replace force

execute if score #rg_snow_travel_mod switch.data matches 26 at @s in switch:game run particle cloud -5818 ~0.5 -3898 3 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 26 at @s run clone from minecraft:overworld -5821 ~ -4000 -5815 ~ -3795 to switch:game -5821 ~0 -4000 strict replace force

execute if score #rg_snow_travel_mod switch.data matches 27 at @s in switch:game run particle cloud -5811 ~0.5 -3898 3 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 27 at @s run clone from minecraft:overworld -5814 ~ -4000 -5808 ~ -3795 to switch:game -5814 ~0 -4000 strict replace force

execute if score #rg_snow_travel_mod switch.data matches 28 at @s in switch:game run particle cloud -5804 ~0.5 -3898 3 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 28 at @s run clone from minecraft:overworld -5807 ~ -4000 -5801 ~ -3795 to switch:game -5807 ~0 -4000 strict replace force

execute if score #rg_snow_travel_mod switch.data matches 29 at @s in switch:game run particle cloud -5797 ~0.5 -3898 3 0 51 0 250 force
execute if score #rg_snow_travel_mod switch.data matches 29 at @s run clone from minecraft:overworld -5800 ~ -4000 -5793 ~ -3795 to switch:game -5800 ~0 -4000 strict replace force

scoreboard players add #rg_snow_travel_mod switch.data 1
execute if score #rg_snow_travel_mod switch.data matches 30 in switch:game run kill @e[type=item,x=-5896,y=100,z=-3897,distance=..1000]
execute if score #rg_snow_travel_mod switch.data matches 30 run scoreboard players add #rg_snow_travel_y switch.data 1
execute if score #rg_snow_travel_mod switch.data matches 30 run scoreboard players set #rg_snow_travel_mod switch.data 0

kill @s

