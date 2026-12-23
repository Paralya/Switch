
#> switch:competitive/reveal/flight/cut_fall_4
#
# @within	switch:competitive/reveal/flight/cut_fall_3 3t replace [ scheduled ]
#

execute as @e[tag=switch.reveal.cut] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{left_rotation:[0f,0f,-0.350f,0.937f]}}
execute as @e[tag=switch.reveal.cut] at @s run tp @s ~ ~-3.240 ~0.540
schedule function switch:competitive/reveal/flight/cut_end 3t replace

