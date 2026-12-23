
#> switch:competitive/ceremony/stage/meet_2
#
# @executed	in switch:game
#
# @within	switch:competitive/ceremony/show_3/step_73 [ in switch:game ]
#

execute as @e[tag=switch.finale.beam] run data modify entity @s teleport_duration set value 7
execute as @e[tag=switch.finale.beam] at @s run rotate @s facing 4.5 119 -2034

