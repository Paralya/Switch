
#> switch:maps/preload/release_area
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:maps/preload/release with storage switch:main preloaded
#
# @args		map (unknown)
#			area (unknown)
#

$schedule clear switch:maps/survival/$(map)/preload
$execute in switch:game run forceload remove $(area)
data remove storage switch:main preloaded

