
#> switch:competitive/map/remember
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:competitive/map/choose with storage switch:competitive temp.candidate
#
# @args		pool (string)
#			map (unknown)
#

$data modify storage switch:competitive seen.$(pool).$(map) set value 1b

