
#> switch:modes/race/turn/tick
#
# @within	switch:modes/race/tick
#

execute if score #race_seconds switch.data matches 1.. if score #detect_end switch.data matches 0 as @a[tag=!detached,tag=!switch.watcher,scores={switch.alive=1}] if function switch:competitive/squads/turns/is_absent run function switch:modes/race/turn/give

execute if score #map_type switch.data matches 0 as @e[tag=shopping_kart.forced_acceleration] run function switch:modes/race/turn/roll

execute if score #map_type switch.data matches 1 as @e[tag=switch.vehicle] run function switch:modes/race/turn/measure

