
#> switch:modes/block_party/start
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:modes/block_party/calls/start
#

# Make sure the map if fully regenerated before starting
execute if score #rg_block_party switch.data matches 1.. run function switch:modes/_common/finish_regeneration {map:"block_party"}
schedule clear switch:maps/survival/block_party/regenerate

effect give @a[tag=!detached] resistance infinite 255 true
effect give @a[tag=!detached] weakness infinite 255 true
effect give @a[tag=!detached] saturation infinite 255 true
effect give @a[tag=!detached] speed infinite 3 true
time of switch:game set 18000

## Téléportation des joueurs
scoreboard players set #do_spreadplayers switch.data 1
function switch:maps/choose_map_for {id:"block_party", maps:["block_party"]}
execute if data storage switch:records block_party run function switch:modes/block_party/translations/record_tellraw with storage switch:records block_party
data modify storage switch:temp block_party_wave set value []

scoreboard players set #block_party_seconds switch.data -1
scoreboard players set #block_party_ticks switch.data -200
scoreboard players set #block_party_round switch.data 1
scoreboard players set #process_end switch.data 0
scoreboard objectives add switch.temp.old_x dummy
scoreboard objectives add switch.temp.old_z dummy
scoreboard objectives add switch.temp.time_since_movement dummy
execute in switch:game run forceload add 4093 -9985 4157 -9855

# Data storage
execute unless data storage switch:maps block_party run data modify storage switch:maps block_party set value []

