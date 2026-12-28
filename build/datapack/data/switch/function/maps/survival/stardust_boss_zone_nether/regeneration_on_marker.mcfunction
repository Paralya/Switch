
#> switch:maps/survival/stardust_boss_zone_nether/regeneration_on_marker
#
# @within	switch:maps/survival/stardust_boss_zone_nether/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_stardust_boss_zone_nether_y switch.data

execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 0 at @s in switch:game run particle cloud -5997 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 0 at @s run clone from minecraft:overworld -6000 ~ -10000 -5993 ~ -9835 to switch:game -6000 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 1 at @s in switch:game run particle cloud -5989 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 1 at @s run clone from minecraft:overworld -5992 ~ -10000 -5985 ~ -9835 to switch:game -5992 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 2 at @s in switch:game run particle cloud -5981 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 2 at @s run clone from minecraft:overworld -5984 ~ -10000 -5978 ~ -9835 to switch:game -5984 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 3 at @s in switch:game run particle cloud -5974 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 3 at @s run clone from minecraft:overworld -5977 ~ -10000 -5970 ~ -9835 to switch:game -5977 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 4 at @s in switch:game run particle cloud -5966 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 4 at @s run clone from minecraft:overworld -5969 ~ -10000 -5962 ~ -9835 to switch:game -5969 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 5 at @s in switch:game run particle cloud -5958 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 5 at @s run clone from minecraft:overworld -5961 ~ -10000 -5954 ~ -9835 to switch:game -5961 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 6 at @s in switch:game run particle cloud -5950 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 6 at @s run clone from minecraft:overworld -5953 ~ -10000 -5947 ~ -9835 to switch:game -5953 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 7 at @s in switch:game run particle cloud -5943 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 7 at @s run clone from minecraft:overworld -5946 ~ -10000 -5939 ~ -9835 to switch:game -5946 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 8 at @s in switch:game run particle cloud -5935 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 8 at @s run clone from minecraft:overworld -5938 ~ -10000 -5931 ~ -9835 to switch:game -5938 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 9 at @s in switch:game run particle cloud -5927 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 9 at @s run clone from minecraft:overworld -5930 ~ -10000 -5923 ~ -9835 to switch:game -5930 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 10 at @s in switch:game run particle cloud -5919 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 10 at @s run clone from minecraft:overworld -5922 ~ -10000 -5916 ~ -9835 to switch:game -5922 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 11 at @s in switch:game run particle cloud -5912 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 11 at @s run clone from minecraft:overworld -5915 ~ -10000 -5908 ~ -9835 to switch:game -5915 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 12 at @s in switch:game run particle cloud -5904 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 12 at @s run clone from minecraft:overworld -5907 ~ -10000 -5900 ~ -9835 to switch:game -5907 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 13 at @s in switch:game run particle cloud -5896 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 13 at @s run clone from minecraft:overworld -5899 ~ -10000 -5892 ~ -9835 to switch:game -5899 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 14 at @s in switch:game run particle cloud -5888 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 14 at @s run clone from minecraft:overworld -5891 ~ -10000 -5885 ~ -9835 to switch:game -5891 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 15 at @s in switch:game run particle cloud -5881 ~0.5 -9918 3 0 41 0 250 force
execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 15 at @s run clone from minecraft:overworld -5884 ~ -10000 -5877 ~ -9835 to switch:game -5884 ~0 -10000 strict replace force

execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 16 at @s in switch:game run particle cloud -5872 ~0.5 -9918 4 0 41 0 250 force
execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 16 at @s run clone from minecraft:overworld -5876 ~ -10000 -5868 ~ -9835 to switch:game -5876 ~0 -10000 strict replace force

scoreboard players add #rg_stardust_boss_zone_nether_mod switch.data 1
execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 17 in switch:game run kill @e[type=item,x=-5934,y=100,z=-9917,distance=..1000]
execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 17 run scoreboard players add #rg_stardust_boss_zone_nether_y switch.data 1
execute if score #rg_stardust_boss_zone_nether_mod switch.data matches 17 run scoreboard players set #rg_stardust_boss_zone_nether_mod switch.data 0

kill @s

