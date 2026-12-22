
#> switch:competitive/ceremony/stage/settle_2
#
# @executed	in switch:competitive & positioned 4.5 110 -31.5
#
# @within	switch:competitive/ceremony/show_3/step_91 [ in switch:competitive & positioned 4.5 110 -31.5 ]
#

execute as @e[type=text_display,tag=switch.finale.numeral,tag=switch.finale.column_2] run data merge entity @s {start_interpolation:-1,interpolation_duration:6,transformation:{translation:[0f,0f,0f],scale:[19f,19f,19f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=block_display,tag=switch.finale.shard,tag=switch.finale.column_2]

