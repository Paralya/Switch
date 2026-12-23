
#> switch:competitive/reveal/winner/step_55
#
# @within	switch:competitive/reveal/winner/tick
#

data merge entity @e[tag=switch.reveal.next,limit=1] {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.3497f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[2.6904f,2.6904f,1f]}}
scoreboard players add #reveal_winner_step switch.data 1

