
#> switch:competitive/reveal/winner/step_38
#
# @within	switch:competitive/reveal/winner/tick
#

data merge entity @e[tag=switch.reveal.next,limit=1] {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.209f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.6074f,1.6074f,1f]}}
scoreboard players add #reveal_winner_step switch.data 1

