
#> switch:competitive/ceremony/seat
#
# @executed	as @a[tag=switch.competitive.viewer]
#
# @within	switch:competitive/ceremony/show_1/step_3 [ as @a[tag=switch.competitive.viewer] ]
#			switch:competitive/ceremony/show_2/step_3 [ as @a[tag=switch.competitive.viewer] ]
#			switch:competitive/ceremony/show_3/step_3 [ as @a[tag=switch.competitive.viewer] ]
#			switch:competitive/ceremony/join
#

function #cinemalya:v1/stop {with:{restore:false}}
attribute @s waypoint_receive_range base set 0
gamemode spectator @s
execute in switch:competitive run tp @s 0.5 105.65 -6.99 -180.0 -0.82

