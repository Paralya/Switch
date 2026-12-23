
#> switch:competitive/reveal/winner/step_42
#
# @within	switch:competitive/reveal/winner/tick
#

execute if score #letters switch.competitive matches 9..13 run data merge entity @e[tag=switch.reveal.winner,limit=1] {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.9791f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[7.5313f,7.5313f,1f]}}
scoreboard players add #reveal_winner_step switch.data 1

