
#> switch:competitive/reveal/winner/step_15
#
# @within	switch:competitive/reveal/winner/tick
#

data merge entity @e[tag=switch.reveal.gold,limit=1] {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-9.3704f,-4.2439f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[18.7407f,8.4878f,0.24f]}}
scoreboard players add #reveal_winner_step switch.data 1

