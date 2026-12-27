
#> switch:modes/fireblast/start
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:modes/fireblast/calls/start
#

effect give @a[tag=!detached] weakness 5 255 true
effect give @a[tag=!detached] saturation infinite 255 true
effect give @a[tag=!detached] resistance infinite 255 true
effect give @a[tag=!detached] regeneration 5 255 true
effect give @a[tag=!detached] night_vision infinite 255 true
effect give @a[tag=!detached] glowing infinite 255 true
function switch:utils/set_dynamic_time

gamerule minecraft:keep_inventory true
gamerule minecraft:block_drops false
gamerule minecraft:mob_griefing true

## Téléportation des joueurs
scoreboard players set #do_spreadplayers switch.data 1
function switch:maps/choose_map_for {id:"fireblast", maps:["fireblast_bubulle","fireblast_cookie","fireblast_pork"]}

scoreboard players set #remaining_time switch.data 596
scoreboard players set #fireblast_seconds switch.data -3
scoreboard players set #fireblast_ticks switch.data 0
scoreboard players set #process_end switch.data 0
scoreboard objectives add switch.temp.cooldown dummy
scoreboard objectives add switch.temp.reload_boost dummy
scoreboard objectives add switch.temp.propelled dummy
scoreboard objectives add switch.temp.propelled_from dummy
scoreboard objectives add switch.temp.sugar dummy
scoreboard objectives add switch.temp.blaze_powder dummy
scoreboard objectives add switch.temp.rabbit_foot dummy

