
#> switch:maps/survival/stardust_boss_zone/regeneration_on_marker
#
# @within	switch:maps/survival/stardust_boss_zone/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_stardust_boss_zone_y switch.data

execute if score #rg_stardust_boss_zone_mod switch.data matches 0 at @s in switch:game run particle cloud -7997 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_mod switch.data matches 0 at @s run clone from minecraft:overworld -8000 ~ -10000 -7993 ~ -9835 to switch:game -8000 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_mod switch.data matches 1 at @s in switch:game run particle cloud -7989 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_mod switch.data matches 1 at @s run clone from minecraft:overworld -7992 ~ -10000 -7985 ~ -9835 to switch:game -7992 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_mod switch.data matches 2 at @s in switch:game run particle cloud -7981 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_mod switch.data matches 2 at @s run clone from minecraft:overworld -7984 ~ -10000 -7978 ~ -9835 to switch:game -7984 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_mod switch.data matches 3 at @s in switch:game run particle cloud -7974 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_mod switch.data matches 3 at @s run clone from minecraft:overworld -7977 ~ -10000 -7970 ~ -9835 to switch:game -7977 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_mod switch.data matches 4 at @s in switch:game run particle cloud -7966 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_mod switch.data matches 4 at @s run clone from minecraft:overworld -7969 ~ -10000 -7962 ~ -9835 to switch:game -7969 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_mod switch.data matches 5 at @s in switch:game run particle cloud -7958 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_mod switch.data matches 5 at @s run clone from minecraft:overworld -7961 ~ -10000 -7954 ~ -9835 to switch:game -7961 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_mod switch.data matches 6 at @s in switch:game run particle cloud -7950 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_mod switch.data matches 6 at @s run clone from minecraft:overworld -7953 ~ -10000 -7947 ~ -9835 to switch:game -7953 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_mod switch.data matches 7 at @s in switch:game run particle cloud -7943 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_mod switch.data matches 7 at @s run clone from minecraft:overworld -7946 ~ -10000 -7939 ~ -9835 to switch:game -7946 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_mod switch.data matches 8 at @s in switch:game run particle cloud -7935 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_mod switch.data matches 8 at @s run clone from minecraft:overworld -7938 ~ -10000 -7931 ~ -9835 to switch:game -7938 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_mod switch.data matches 9 at @s in switch:game run particle cloud -7927 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_mod switch.data matches 9 at @s run clone from minecraft:overworld -7930 ~ -10000 -7923 ~ -9835 to switch:game -7930 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_mod switch.data matches 10 at @s in switch:game run particle cloud -7919 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_mod switch.data matches 10 at @s run clone from minecraft:overworld -7922 ~ -10000 -7916 ~ -9835 to switch:game -7922 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_mod switch.data matches 11 at @s in switch:game run particle cloud -7912 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_mod switch.data matches 11 at @s run clone from minecraft:overworld -7915 ~ -10000 -7908 ~ -9835 to switch:game -7915 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_mod switch.data matches 12 at @s in switch:game run particle cloud -7904 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_mod switch.data matches 12 at @s run clone from minecraft:overworld -7907 ~ -10000 -7900 ~ -9835 to switch:game -7907 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_mod switch.data matches 13 at @s in switch:game run particle cloud -7896 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_mod switch.data matches 13 at @s run clone from minecraft:overworld -7899 ~ -10000 -7892 ~ -9835 to switch:game -7899 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_mod switch.data matches 14 at @s in switch:game run particle cloud -7888 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_mod switch.data matches 14 at @s run clone from minecraft:overworld -7891 ~ -10000 -7885 ~ -9835 to switch:game -7891 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_mod switch.data matches 15 at @s in switch:game run particle cloud -7881 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_mod switch.data matches 15 at @s run clone from minecraft:overworld -7884 ~ -10000 -7877 ~ -9835 to switch:game -7884 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_mod switch.data matches 16 at @s in switch:game run particle cloud -7872 ~0.5 -9918 4 0 41 0 250 force
execute if score #rg_stardust_boss_zone_mod switch.data matches 16 at @s run clone from minecraft:overworld -7876 ~ -10000 -7868 ~ -9835 to switch:game -7876 ~0 -10000 strict replace force

scoreboard players add #rg_stardust_boss_zone_mod switch.data 1
execute if score #rg_stardust_boss_zone_mod switch.data matches 17 in switch:game run kill @e[type=item,x=-7934,y=100,z=-9917,distance=..1000]
execute if score #rg_stardust_boss_zone_mod switch.data matches 17 run scoreboard players add #rg_stardust_boss_zone_y switch.data 1
execute if score #rg_stardust_boss_zone_mod switch.data matches 17 run scoreboard players set #rg_stardust_boss_zone_mod switch.data 0

kill @s

