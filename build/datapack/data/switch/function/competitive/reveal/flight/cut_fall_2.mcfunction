
#> switch:competitive/reveal/flight/cut_fall_2
#
# @within	switch:competitive/reveal/flight/cut_fall_1 3t replace [ scheduled ]
#

execute as @e[tag=switch.reveal.cut] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{left_rotation:[0f,0f,-0.126f,0.992f]}}
execute as @e[tag=switch.reveal.cut] at @s run tp @s ~ ~-1.800 ~0.300
schedule function switch:competitive/reveal/flight/cut_fall_3 3t replace

