
#> switch:maps/survival/elza_dual_biomes/regeneration_on_marker
#
# @within	switch:maps/survival/elza_dual_biomes/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_elza_dual_biomes_y switch.data

execute if score #rg_elza_dual_biomes_mod switch.data matches 0 at @s in switch:game run particle cloud -1997 ~0.5 -11979 3 0 10 0 250 force
execute if score #rg_elza_dual_biomes_mod switch.data matches 0 at @s run clone from minecraft:overworld -2000 ~ -12000 -1993 ~ -11958 to switch:game -2000 ~0 -12000 strict replace force

execute if score #rg_elza_dual_biomes_mod switch.data matches 1 at @s in switch:game run particle cloud -1988 ~0.5 -11979 4 0 10 0 250 force
execute if score #rg_elza_dual_biomes_mod switch.data matches 1 at @s run clone from minecraft:overworld -1992 ~ -12000 -1984 ~ -11958 to switch:game -1992 ~0 -12000 strict replace force

execute if score #rg_elza_dual_biomes_mod switch.data matches 2 at @s in switch:game run particle cloud -1980 ~0.5 -11979 3 0 10 0 250 force
execute if score #rg_elza_dual_biomes_mod switch.data matches 2 at @s run clone from minecraft:overworld -1983 ~ -12000 -1976 ~ -11958 to switch:game -1983 ~0 -12000 strict replace force

execute if score #rg_elza_dual_biomes_mod switch.data matches 3 at @s in switch:game run particle cloud -1971 ~0.5 -11979 4 0 10 0 250 force
execute if score #rg_elza_dual_biomes_mod switch.data matches 3 at @s run clone from minecraft:overworld -1975 ~ -12000 -1967 ~ -11958 to switch:game -1975 ~0 -12000 strict replace force

execute if score #rg_elza_dual_biomes_mod switch.data matches 4 at @s in switch:game run particle cloud -1962 ~0.5 -11979 4 0 10 0 250 force
execute if score #rg_elza_dual_biomes_mod switch.data matches 4 at @s run clone from minecraft:overworld -1966 ~ -12000 -1958 ~ -11958 to switch:game -1966 ~0 -12000 strict replace force

scoreboard players add #rg_elza_dual_biomes_mod switch.data 1
execute if score #rg_elza_dual_biomes_mod switch.data matches 5 in switch:game run kill @e[type=item,x=-1979,y=100,z=-11979,distance=..1000]
execute if score #rg_elza_dual_biomes_mod switch.data matches 5 run scoreboard players add #rg_elza_dual_biomes_y switch.data 1
execute if score #rg_elza_dual_biomes_mod switch.data matches 5 run scoreboard players set #rg_elza_dual_biomes_mod switch.data 0

kill @s

