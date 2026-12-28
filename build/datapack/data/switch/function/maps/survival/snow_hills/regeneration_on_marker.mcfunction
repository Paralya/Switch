
#> switch:maps/survival/snow_hills/regeneration_on_marker
#
# @within	switch:maps/survival/snow_hills/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_snow_hills_y switch.data

execute if score #rg_snow_hills_mod switch.data matches 0 at @s in switch:game run particle cloud -7997 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 0 at @s run clone from minecraft:overworld -8000 ~ -4000 -7993 ~ -3815 to switch:game -8000 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 1 at @s in switch:game run particle cloud -7989 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 1 at @s run clone from minecraft:overworld -7992 ~ -4000 -7986 ~ -3815 to switch:game -7992 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 2 at @s in switch:game run particle cloud -7982 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 2 at @s run clone from minecraft:overworld -7985 ~ -4000 -7978 ~ -3815 to switch:game -7985 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 3 at @s in switch:game run particle cloud -7974 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 3 at @s run clone from minecraft:overworld -7977 ~ -4000 -7970 ~ -3815 to switch:game -7977 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 4 at @s in switch:game run particle cloud -7966 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 4 at @s run clone from minecraft:overworld -7969 ~ -4000 -7962 ~ -3815 to switch:game -7969 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 5 at @s in switch:game run particle cloud -7958 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 5 at @s run clone from minecraft:overworld -7961 ~ -4000 -7955 ~ -3815 to switch:game -7961 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 6 at @s in switch:game run particle cloud -7951 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 6 at @s run clone from minecraft:overworld -7954 ~ -4000 -7947 ~ -3815 to switch:game -7954 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 7 at @s in switch:game run particle cloud -7943 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 7 at @s run clone from minecraft:overworld -7946 ~ -4000 -7939 ~ -3815 to switch:game -7946 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 8 at @s in switch:game run particle cloud -7935 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 8 at @s run clone from minecraft:overworld -7938 ~ -4000 -7932 ~ -3815 to switch:game -7938 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 9 at @s in switch:game run particle cloud -7928 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 9 at @s run clone from minecraft:overworld -7931 ~ -4000 -7924 ~ -3815 to switch:game -7931 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 10 at @s in switch:game run particle cloud -7920 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 10 at @s run clone from minecraft:overworld -7923 ~ -4000 -7916 ~ -3815 to switch:game -7923 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 11 at @s in switch:game run particle cloud -7912 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 11 at @s run clone from minecraft:overworld -7915 ~ -4000 -7908 ~ -3815 to switch:game -7915 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 12 at @s in switch:game run particle cloud -7904 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 12 at @s run clone from minecraft:overworld -7907 ~ -4000 -7901 ~ -3815 to switch:game -7907 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 13 at @s in switch:game run particle cloud -7897 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 13 at @s run clone from minecraft:overworld -7900 ~ -4000 -7893 ~ -3815 to switch:game -7900 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 14 at @s in switch:game run particle cloud -7889 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 14 at @s run clone from minecraft:overworld -7892 ~ -4000 -7885 ~ -3815 to switch:game -7892 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 15 at @s in switch:game run particle cloud -7881 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 15 at @s run clone from minecraft:overworld -7884 ~ -4000 -7878 ~ -3815 to switch:game -7884 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 16 at @s in switch:game run particle cloud -7874 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 16 at @s run clone from minecraft:overworld -7877 ~ -4000 -7870 ~ -3815 to switch:game -7877 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 17 at @s in switch:game run particle cloud -7866 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 17 at @s run clone from minecraft:overworld -7869 ~ -4000 -7862 ~ -3815 to switch:game -7869 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 18 at @s in switch:game run particle cloud -7858 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 18 at @s run clone from minecraft:overworld -7861 ~ -4000 -7855 ~ -3815 to switch:game -7861 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 19 at @s in switch:game run particle cloud -7851 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 19 at @s run clone from minecraft:overworld -7854 ~ -4000 -7847 ~ -3815 to switch:game -7854 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 20 at @s in switch:game run particle cloud -7843 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 20 at @s run clone from minecraft:overworld -7846 ~ -4000 -7839 ~ -3815 to switch:game -7846 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 21 at @s in switch:game run particle cloud -7835 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 21 at @s run clone from minecraft:overworld -7838 ~ -4000 -7831 ~ -3815 to switch:game -7838 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 22 at @s in switch:game run particle cloud -7827 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 22 at @s run clone from minecraft:overworld -7830 ~ -4000 -7824 ~ -3815 to switch:game -7830 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 23 at @s in switch:game run particle cloud -7820 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 23 at @s run clone from minecraft:overworld -7823 ~ -4000 -7816 ~ -3815 to switch:game -7823 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 24 at @s in switch:game run particle cloud -7812 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 24 at @s run clone from minecraft:overworld -7815 ~ -4000 -7808 ~ -3815 to switch:game -7815 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 25 at @s in switch:game run particle cloud -7804 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 25 at @s run clone from minecraft:overworld -7807 ~ -4000 -7801 ~ -3815 to switch:game -7807 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 26 at @s in switch:game run particle cloud -7797 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 26 at @s run clone from minecraft:overworld -7800 ~ -4000 -7793 ~ -3815 to switch:game -7800 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 27 at @s in switch:game run particle cloud -7789 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 27 at @s run clone from minecraft:overworld -7792 ~ -4000 -7785 ~ -3815 to switch:game -7792 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 28 at @s in switch:game run particle cloud -7781 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 28 at @s run clone from minecraft:overworld -7784 ~ -4000 -7777 ~ -3815 to switch:game -7784 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 29 at @s in switch:game run particle cloud -7773 ~0.5 -3908 3 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 29 at @s run clone from minecraft:overworld -7776 ~ -4000 -7770 ~ -3815 to switch:game -7776 ~0 -4000 strict replace force

execute if score #rg_snow_hills_mod switch.data matches 30 at @s in switch:game run particle cloud -7765 ~0.5 -3908 4 0 46 0 250 force
execute if score #rg_snow_hills_mod switch.data matches 30 at @s run clone from minecraft:overworld -7769 ~ -4000 -7761 ~ -3815 to switch:game -7769 ~0 -4000 strict replace force

scoreboard players add #rg_snow_hills_mod switch.data 1
execute if score #rg_snow_hills_mod switch.data matches 31 in switch:game run kill @e[type=item,x=-7880,y=100,z=-3907,distance=..1000]
execute if score #rg_snow_hills_mod switch.data matches 31 run scoreboard players add #rg_snow_hills_y switch.data 1
execute if score #rg_snow_hills_mod switch.data matches 31 run scoreboard players set #rg_snow_hills_mod switch.data 0

kill @s

