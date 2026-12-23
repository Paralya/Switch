
#> switch:competitive/reveal/flight/cut_fall_0
#
# @within	switch:competitive/reveal/flight/cut_bar 2t replace [ scheduled ]
#

execute as @e[tag=switch.reveal.cut] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{left_rotation:[0f,0f,-0.014f,1.000f]}}
execute as @e[tag=switch.reveal.cut] at @s run tp @s ~ ~-0.360 ~0.060
schedule function switch:competitive/reveal/flight/cut_fall_1 3t replace

