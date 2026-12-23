
#> switch:competitive/reveal/winner/step_40
#
# @within	switch:competitive/reveal/winner/tick
#

data merge entity @e[tag=switch.reveal.board,limit=1] {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-9.15f,-5.1262f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[18.3f,10.2523f,0.26f]}}
scoreboard players add #reveal_winner_step switch.data 1

