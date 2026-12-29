
#> switch:border/measure
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:border/start with storage switch:main
#
# @args		map (unknown)
#

$data modify storage switch:border area set from storage switch:border areas.$(map)
execute store result score #border_half switch.data run data get storage switch:border area.half 100
execute store result score #border_x switch.data run data get storage switch:border area.x 100
execute store result score #border_z switch.data run data get storage switch:border area.z 100
function switch:border/resize

