
#> switch:competitive/ceremony/stage/meet_0
#
# @executed	in switch:competitive
#
# @within	switch:competitive/ceremony/show_1/step_94 [ in switch:competitive ]
#			switch:competitive/ceremony/show_2/step_163 [ in switch:competitive ]
#			switch:competitive/ceremony/show_3/step_232 [ in switch:competitive ]
#

execute as @e[tag=switch.finale.beam] run data modify entity @s teleport_duration set value 7
execute as @e[tag=switch.finale.beam] at @s run rotate @s facing 0.5 140 -34

