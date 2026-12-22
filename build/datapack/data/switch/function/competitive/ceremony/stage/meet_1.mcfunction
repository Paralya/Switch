
#> switch:competitive/ceremony/stage/meet_1
#
# @executed	in switch:competitive
#
# @within	switch:competitive/ceremony/show_2/step_80 [ in switch:competitive ]
#			switch:competitive/ceremony/show_3/step_149 [ in switch:competitive ]
#

execute as @e[tag=switch.finale.beam] run data modify entity @s teleport_duration set value 7
execute as @e[tag=switch.finale.beam] at @s run rotate @s facing -3.5 127 -34

