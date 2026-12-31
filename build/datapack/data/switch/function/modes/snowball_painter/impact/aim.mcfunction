
#> switch:modes/snowball_painter/impact/aim
#
# @executed	as @e[type=marker,tag=switch.marker,predicate=!switch:has_vehicle,sort=random] & at @s
#
# @within	switch:modes/snowball_painter/explode_marker with storage switch:temp painter
#
# @args		x (unknown)
#			y (unknown)
#			z (unknown)
#

$execute positioned ~ ~-0.25 ~ facing ~$(x) ~$(y) ~$(z) run function switch:modes/snowball_painter/impact/advance

