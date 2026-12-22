
#> switch:competitive/reveal/flight/place
#
# @executed	as @e[type=item_display,tag=switch.reveal.thrown] & at @s
#
# @within	switch:competitive/reveal/flight/step with storage switch:competitive temp.orb
#
# @args		x (unknown)
#			y (unknown)
#			z (unknown)
#			to_tip (unknown)
#			spin (unknown)
#

$execute positioned $(x) $(y) $(z) run tp @s ~$(to_tip) ~ ~ ~$(spin) ~

