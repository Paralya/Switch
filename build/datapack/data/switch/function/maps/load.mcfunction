
#> switch:maps/load
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:maps/choose_map_for
#			switch:competitive/map/choose
#

# The map is known since the intro card opened when it was preloaded, see preload/main
execute unless data storage switch:main next_map run function switch:maps/pick
data modify storage switch:main map set from storage switch:main next_map
data modify storage switch:main previous_map set from storage switch:main map

# Load map, whose chunks are then kept by the players placed on it
function switch:maps/load_gamemode
function switch:maps/preload/release

# Log message of which map is loaded
function switch:engine/log_message/map_selected with storage switch:main

# Add map to history
data modify storage switch:main history.maps prepend from storage switch:main map

# As a new map is loaded, it has not been already regenerated
scoreboard players reset #already_regenerated switch.data

