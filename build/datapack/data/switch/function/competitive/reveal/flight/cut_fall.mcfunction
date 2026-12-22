
#> switch:competitive/reveal/flight/cut_fall
#
# @within	switch:competitive/reveal/flight/cut_bar 2t append [ scheduled ]
#

execute as @e[tag=switch.reveal.cut] run data merge entity @s {start_interpolation:0,interpolation_duration:16,transformation:{left_rotation:[0f,0f,-0.35f,0.94f]}}
execute as @e[tag=switch.reveal.cut] at @s run tp @s ~ ~-9 ~1.5
schedule function switch:competitive/reveal/flight/cut_end 16t append

