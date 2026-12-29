
#> switch:modes/tnt_run/start
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:modes/tnt_run/calls/start
#

effect give @a[tag=!detached] weakness infinite 255 true
effect give @a[tag=!detached] saturation infinite 255 true
execute as @a[tag=!detached] at @s run function switch:modes/tnt_run/give_items
function switch:utils/set_dynamic_time

## Téléportation des joueurs
scoreboard players set #do_spreadplayers switch.data 1
function switch:maps/choose_map_for {id:"tnt_run", maps:["tnt_run_futuristic","arti_tnt_run_tower","elza_dual_biomes"]}

gamerule minecraft:fall_damage false
gamerule minecraft:block_drops false

# Dash system objectives and per-player reset
scoreboard objectives add switch.temp.blocks dummy
scoreboard objectives add switch.temp.dashes dummy
scoreboard objectives add switch.temp.dashes_used dummy
scoreboard objectives add switch.temp.dash_next dummy
scoreboard objectives add switch.temp.dash_gap dummy
scoreboard players set @a[tag=!detached] switch.temp.blocks 0
scoreboard players set @a[tag=!detached] switch.temp.dashes 0
scoreboard players set @a[tag=!detached] switch.temp.dash_next 100
scoreboard players set @a[tag=!detached] switch.temp.dash_gap 100

scoreboard players set #tnt_run_seconds switch.data -6
scoreboard players set #tnt_run_ticks switch.data 0
scoreboard players set #process_end switch.data 0

