
#> switch:welcome/scenes/pillars/find
#
# @executed	as @e[tag=switch.welcome.actor,distance=..48] & at @s
#
# @within	switch:welcome/scenes/pillars/play with storage switch:welcome step
#
# @args		frame (unknown)
#

$data modify storage switch:welcome step.at set from storage switch:welcome frames.pillars[$(frame)]

