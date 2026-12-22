
#> switch:competitive/ceremony/stage/cool
#
# @executed	in switch:competitive
#
# @within	switch:competitive/ceremony/show_1/step_25 [ in switch:competitive ]
#			switch:competitive/ceremony/show_2/step_25 [ in switch:competitive ]
#			switch:competitive/ceremony/show_2/step_108 [ in switch:competitive ]
#			switch:competitive/ceremony/show_3/step_25 [ in switch:competitive ]
#			switch:competitive/ceremony/show_3/step_101 [ in switch:competitive ]
#			switch:competitive/ceremony/show_3/step_177 [ in switch:competitive ]
#

execute as @e[tag=switch.finale.beam] run data modify entity @s background set value 748477695
execute as @e[tag=switch.finale.beam] run data modify entity @s teleport_duration set value 24

