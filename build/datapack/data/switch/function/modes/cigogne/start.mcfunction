
#> switch:modes/cigogne/start
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:modes/cigogne/calls/start
#

execute as @a[tag=!detached] run gamemode survival @s
effect give @a[tag=!detached] weakness 10 255 true
effect give @a[tag=!detached] saturation 10 255 true
effect give @a[tag=!detached] resistance 10 255 true
effect give @a[tag=!detached] regeneration 10 255 true
effect give @a[tag=!detached] speed infinite 1 true
effect give @a[tag=!detached] jump_boost infinite 2 true
effect give @a[tag=!detached] invisibility infinite 255 true
function switch:utils/set_dynamic_time

## Téléportation des joueurs
scoreboard players set #do_spreadplayers switch.data 1
function switch:maps/choose_map_for {id:"cigogne", maps:["cigogne"]}
function switch:border/start {after:90,last:10}
scoreboard players operation #border_speed switch.data *= #2 switch.data

gamerule minecraft:natural_health_regeneration false
gamerule minecraft:keep_inventory true

function switch:modes/cigogne/translations/start

scoreboard players set #remaining_time switch.data 901
scoreboard players set #cigogne_seconds switch.data -1
scoreboard players set #cigogne_ticks switch.data 0
scoreboard players set #process_end switch.data 0
function switch:modes/_common/recap/start/kills
scoreboard objectives add switch.temp.kill playerKillCount
scoreboard objectives add switch.temp.playerKill playerKillCount
scoreboard objectives add switch.temp.sneak dummy
scoreboard objectives setdisplay list switch.health

execute as @a[tag=!detached] run function switch:modes/cigogne/give_items

