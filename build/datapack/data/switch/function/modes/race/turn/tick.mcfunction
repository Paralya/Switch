
#> switch:modes/race/turn/tick
#
# @within	switch:modes/race/tick
#

execute if score #map_type switch.data matches 0 as @e[tag=shopping_kart.forced_acceleration] run function switch:modes/race/turn/roll

execute if score #map_type switch.data matches 1 as @e[tag=switch.vehicle] run function switch:modes/race/turn/measure

