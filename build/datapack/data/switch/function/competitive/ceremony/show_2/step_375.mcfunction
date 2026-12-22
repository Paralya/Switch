
#> switch:competitive/ceremony/show_2/step_375
#
# @within	switch:competitive/ceremony/show_2/tick
#

execute as @e[type=block_display,tag=switch.finale.ring_13] run data merge entity @s {start_interpolation:-1,interpolation_duration:5,transformation:{translation:[-0.48f,-0.48f,-0.48f],scale:[0.96f,0.96f,0.96f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
scoreboard players add #finale_step switch.data 1

