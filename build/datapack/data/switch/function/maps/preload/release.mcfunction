
#> switch:maps/preload/release
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:maps/load
#			switch:engine/disable
#			switch:maps/preload/main
#

data remove storage switch:main next_map
scoreboard players set #preload switch.data 0
execute if data storage switch:main preloaded run function switch:maps/preload/release_area with storage switch:main preloaded

