
#> switch:competitive/reveal/flight/cut_fall_3
#
# @within	switch:competitive/reveal/flight/cut_fall_2 3t replace [ scheduled ]
#

execute as @e[tag=switch.reveal.cut] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{left_rotation:[0f,0f,-0.224f,0.975f]}}
execute as @e[tag=switch.reveal.cut] at @s run tp @s ~ ~-2.520 ~0.420
schedule function switch:competitive/reveal/flight/cut_fall_4 3t replace

