
#> switch:competitive/reveal/flight/cut_fall_1
#
# @within	switch:competitive/reveal/flight/cut_fall_0 3t replace [ scheduled ]
#

execute as @e[tag=switch.reveal.cut] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{left_rotation:[0f,0f,-0.056f,0.998f]}}
execute as @e[tag=switch.reveal.cut] at @s run tp @s ~ ~-1.080 ~0.180
schedule function switch:competitive/reveal/flight/cut_fall_2 3t replace

