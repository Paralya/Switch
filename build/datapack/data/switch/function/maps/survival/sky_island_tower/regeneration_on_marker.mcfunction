
#> switch:maps/survival/sky_island_tower/regeneration_on_marker
#
# @within	switch:maps/survival/sky_island_tower/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_sky_island_tower_y switch.data

execute if score #rg_sky_island_tower_mod switch.data matches 0 at @s in switch:game run particle cloud -7995 ~0.5 8047 5 0 23 0 250 force
execute if score #rg_sky_island_tower_mod switch.data matches 0 at @s run clone from minecraft:overworld -8000 ~ 8000 -7990 ~ 8094 to switch:game -8000 ~0 8000 strict replace force

execute if score #rg_sky_island_tower_mod switch.data matches 1 at @s in switch:game run particle cloud -7984 ~0.5 8047 5 0 23 0 250 force
execute if score #rg_sky_island_tower_mod switch.data matches 1 at @s run clone from minecraft:overworld -7989 ~ 8000 -7979 ~ 8094 to switch:game -7989 ~0 8000 strict replace force

execute if score #rg_sky_island_tower_mod switch.data matches 2 at @s in switch:game run particle cloud -7974 ~0.5 8047 4 0 23 0 250 force
execute if score #rg_sky_island_tower_mod switch.data matches 2 at @s run clone from minecraft:overworld -7978 ~ 8000 -7969 ~ 8094 to switch:game -7978 ~0 8000 strict replace force

execute if score #rg_sky_island_tower_mod switch.data matches 3 at @s in switch:game run particle cloud -7963 ~0.5 8047 5 0 23 0 250 force
execute if score #rg_sky_island_tower_mod switch.data matches 3 at @s run clone from minecraft:overworld -7968 ~ 8000 -7958 ~ 8094 to switch:game -7968 ~0 8000 strict replace force

execute if score #rg_sky_island_tower_mod switch.data matches 4 at @s in switch:game run particle cloud -7952 ~0.5 8047 5 0 23 0 250 force
execute if score #rg_sky_island_tower_mod switch.data matches 4 at @s run clone from minecraft:overworld -7957 ~ 8000 -7947 ~ 8094 to switch:game -7957 ~0 8000 strict replace force

execute if score #rg_sky_island_tower_mod switch.data matches 5 at @s in switch:game run particle cloud -7941 ~0.5 8047 5 0 23 0 250 force
execute if score #rg_sky_island_tower_mod switch.data matches 5 at @s run clone from minecraft:overworld -7946 ~ 8000 -7936 ~ 8094 to switch:game -7946 ~0 8000 strict replace force

execute if score #rg_sky_island_tower_mod switch.data matches 6 at @s in switch:game run particle cloud -7931 ~0.5 8047 4 0 23 0 250 force
execute if score #rg_sky_island_tower_mod switch.data matches 6 at @s run clone from minecraft:overworld -7935 ~ 8000 -7926 ~ 8094 to switch:game -7935 ~0 8000 strict replace force

execute if score #rg_sky_island_tower_mod switch.data matches 7 at @s in switch:game run particle cloud -7920 ~0.5 8047 5 0 23 0 250 force
execute if score #rg_sky_island_tower_mod switch.data matches 7 at @s run clone from minecraft:overworld -7925 ~ 8000 -7915 ~ 8094 to switch:game -7925 ~0 8000 strict replace force

execute if score #rg_sky_island_tower_mod switch.data matches 8 at @s in switch:game run particle cloud -7909 ~0.5 8047 5 0 23 0 250 force
execute if score #rg_sky_island_tower_mod switch.data matches 8 at @s run clone from minecraft:overworld -7914 ~ 8000 -7903 ~ 8094 to switch:game -7914 ~0 8000 strict replace force

scoreboard players add #rg_sky_island_tower_mod switch.data 1
execute if score #rg_sky_island_tower_mod switch.data matches 9 in switch:game run kill @e[type=item,x=-7951,y=100,z=8047,distance=..1000]
execute if score #rg_sky_island_tower_mod switch.data matches 9 run scoreboard players add #rg_sky_island_tower_y switch.data 1
execute if score #rg_sky_island_tower_mod switch.data matches 9 run scoreboard players set #rg_sky_island_tower_mod switch.data 0

kill @s

