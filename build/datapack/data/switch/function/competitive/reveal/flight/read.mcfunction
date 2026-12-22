
#> switch:competitive/reveal/flight/read
#
# @executed	as @e[type=item_display,tag=switch.reveal.thrown] & at @s
#
# @within	switch:competitive/reveal/flight/step with storage switch:competitive temp.orb
#
# @args		lane (unknown)
#			age (unknown)
#			tip (unknown)
#			row (unknown)
#

$data modify storage switch:competitive temp.orb.x set from storage switch:competitive flight.x[$(lane)][$(age)]
$data modify storage switch:competitive temp.orb.to_tip set from storage switch:competitive flight.tip[$(tip)][$(age)]
$data modify storage switch:competitive temp.orb.y set from storage switch:competitive flight.y[$(row)][$(age)]
$data modify storage switch:competitive temp.orb.z set from storage switch:competitive flight.z[$(age)]

