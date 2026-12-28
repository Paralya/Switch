
#> switch:maps/survival/hills_land/regeneration_on_marker
#
# @within	switch:maps/survival/hills_land/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_hills_land_y switch.data

execute if score #rg_hills_land_mod switch.data matches 0 at @s in switch:game run particle cloud 6897 ~0.5 -5280 2 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 0 at @s run clone from minecraft:overworld 6895 ~ -5393 6900 ~ -5166 to switch:game 6895 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 1 at @s in switch:game run particle cloud 6904 ~0.5 -5280 3 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 1 at @s run clone from minecraft:overworld 6901 ~ -5393 6907 ~ -5166 to switch:game 6901 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 2 at @s in switch:game run particle cloud 6910 ~0.5 -5280 2 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 2 at @s run clone from minecraft:overworld 6908 ~ -5393 6913 ~ -5166 to switch:game 6908 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 3 at @s in switch:game run particle cloud 6917 ~0.5 -5280 3 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 3 at @s run clone from minecraft:overworld 6914 ~ -5393 6920 ~ -5166 to switch:game 6914 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 4 at @s in switch:game run particle cloud 6923 ~0.5 -5280 2 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 4 at @s run clone from minecraft:overworld 6921 ~ -5393 6926 ~ -5166 to switch:game 6921 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 5 at @s in switch:game run particle cloud 6930 ~0.5 -5280 3 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 5 at @s run clone from minecraft:overworld 6927 ~ -5393 6933 ~ -5166 to switch:game 6927 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 6 at @s in switch:game run particle cloud 6936 ~0.5 -5280 2 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 6 at @s run clone from minecraft:overworld 6934 ~ -5393 6939 ~ -5166 to switch:game 6934 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 7 at @s in switch:game run particle cloud 6943 ~0.5 -5280 3 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 7 at @s run clone from minecraft:overworld 6940 ~ -5393 6946 ~ -5166 to switch:game 6940 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 8 at @s in switch:game run particle cloud 6949 ~0.5 -5280 2 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 8 at @s run clone from minecraft:overworld 6947 ~ -5393 6952 ~ -5166 to switch:game 6947 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 9 at @s in switch:game run particle cloud 6955 ~0.5 -5280 2 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 9 at @s run clone from minecraft:overworld 6953 ~ -5393 6958 ~ -5166 to switch:game 6953 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 10 at @s in switch:game run particle cloud 6962 ~0.5 -5280 3 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 10 at @s run clone from minecraft:overworld 6959 ~ -5393 6965 ~ -5166 to switch:game 6959 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 11 at @s in switch:game run particle cloud 6968 ~0.5 -5280 2 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 11 at @s run clone from minecraft:overworld 6966 ~ -5393 6971 ~ -5166 to switch:game 6966 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 12 at @s in switch:game run particle cloud 6975 ~0.5 -5280 3 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 12 at @s run clone from minecraft:overworld 6972 ~ -5393 6978 ~ -5166 to switch:game 6972 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 13 at @s in switch:game run particle cloud 6981 ~0.5 -5280 2 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 13 at @s run clone from minecraft:overworld 6979 ~ -5393 6984 ~ -5166 to switch:game 6979 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 14 at @s in switch:game run particle cloud 6988 ~0.5 -5280 3 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 14 at @s run clone from minecraft:overworld 6985 ~ -5393 6991 ~ -5166 to switch:game 6985 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 15 at @s in switch:game run particle cloud 6994 ~0.5 -5280 2 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 15 at @s run clone from minecraft:overworld 6992 ~ -5393 6997 ~ -5166 to switch:game 6992 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 16 at @s in switch:game run particle cloud 7001 ~0.5 -5280 3 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 16 at @s run clone from minecraft:overworld 6998 ~ -5393 7004 ~ -5166 to switch:game 6998 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 17 at @s in switch:game run particle cloud 7007 ~0.5 -5280 2 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 17 at @s run clone from minecraft:overworld 7005 ~ -5393 7010 ~ -5166 to switch:game 7005 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 18 at @s in switch:game run particle cloud 7013 ~0.5 -5280 2 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 18 at @s run clone from minecraft:overworld 7011 ~ -5393 7016 ~ -5166 to switch:game 7011 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 19 at @s in switch:game run particle cloud 7020 ~0.5 -5280 3 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 19 at @s run clone from minecraft:overworld 7017 ~ -5393 7023 ~ -5166 to switch:game 7017 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 20 at @s in switch:game run particle cloud 7026 ~0.5 -5280 2 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 20 at @s run clone from minecraft:overworld 7024 ~ -5393 7029 ~ -5166 to switch:game 7024 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 21 at @s in switch:game run particle cloud 7033 ~0.5 -5280 3 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 21 at @s run clone from minecraft:overworld 7030 ~ -5393 7036 ~ -5166 to switch:game 7030 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 22 at @s in switch:game run particle cloud 7039 ~0.5 -5280 2 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 22 at @s run clone from minecraft:overworld 7037 ~ -5393 7042 ~ -5166 to switch:game 7037 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 23 at @s in switch:game run particle cloud 7046 ~0.5 -5280 3 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 23 at @s run clone from minecraft:overworld 7043 ~ -5393 7049 ~ -5166 to switch:game 7043 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 24 at @s in switch:game run particle cloud 7052 ~0.5 -5280 2 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 24 at @s run clone from minecraft:overworld 7050 ~ -5393 7055 ~ -5166 to switch:game 7050 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 25 at @s in switch:game run particle cloud 7059 ~0.5 -5280 3 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 25 at @s run clone from minecraft:overworld 7056 ~ -5393 7062 ~ -5166 to switch:game 7056 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 26 at @s in switch:game run particle cloud 7065 ~0.5 -5280 2 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 26 at @s run clone from minecraft:overworld 7063 ~ -5393 7068 ~ -5166 to switch:game 7063 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 27 at @s in switch:game run particle cloud 7071 ~0.5 -5280 2 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 27 at @s run clone from minecraft:overworld 7069 ~ -5393 7074 ~ -5166 to switch:game 7069 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 28 at @s in switch:game run particle cloud 7078 ~0.5 -5280 3 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 28 at @s run clone from minecraft:overworld 7075 ~ -5393 7081 ~ -5166 to switch:game 7075 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 29 at @s in switch:game run particle cloud 7084 ~0.5 -5280 2 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 29 at @s run clone from minecraft:overworld 7082 ~ -5393 7087 ~ -5166 to switch:game 7082 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 30 at @s in switch:game run particle cloud 7091 ~0.5 -5280 3 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 30 at @s run clone from minecraft:overworld 7088 ~ -5393 7094 ~ -5166 to switch:game 7088 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 31 at @s in switch:game run particle cloud 7097 ~0.5 -5280 2 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 31 at @s run clone from minecraft:overworld 7095 ~ -5393 7100 ~ -5166 to switch:game 7095 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 32 at @s in switch:game run particle cloud 7104 ~0.5 -5280 3 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 32 at @s run clone from minecraft:overworld 7101 ~ -5393 7107 ~ -5166 to switch:game 7101 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 33 at @s in switch:game run particle cloud 7110 ~0.5 -5280 2 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 33 at @s run clone from minecraft:overworld 7108 ~ -5393 7113 ~ -5166 to switch:game 7108 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 34 at @s in switch:game run particle cloud 7117 ~0.5 -5280 3 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 34 at @s run clone from minecraft:overworld 7114 ~ -5393 7120 ~ -5166 to switch:game 7114 ~0 -5393 strict replace force

execute if score #rg_hills_land_mod switch.data matches 35 at @s in switch:game run particle cloud 7124 ~0.5 -5280 3 0 56 0 250 force
execute if score #rg_hills_land_mod switch.data matches 35 at @s run clone from minecraft:overworld 7121 ~ -5393 7127 ~ -5166 to switch:game 7121 ~0 -5393 strict replace force

scoreboard players add #rg_hills_land_mod switch.data 1
execute if score #rg_hills_land_mod switch.data matches 36 in switch:game run kill @e[type=item,x=7011,y=85,z=-5279,distance=..1000]
execute if score #rg_hills_land_mod switch.data matches 36 run scoreboard players add #rg_hills_land_y switch.data 1
execute if score #rg_hills_land_mod switch.data matches 36 run scoreboard players set #rg_hills_land_mod switch.data 0

kill @s

