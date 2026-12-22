
#> switch:competitive/ceremony/stage/settle_0
#
# @executed	in switch:competitive & positioned 0.5 131 -31.5
#
# @within	switch:competitive/ceremony/show_1/step_117 [ in switch:competitive & positioned 0.5 131 -31.5 ]
#			switch:competitive/ceremony/show_2/step_186 [ in switch:competitive & positioned 0.5 131 -31.5 ]
#			switch:competitive/ceremony/show_3/step_255 [ in switch:competitive & positioned 0.5 131 -31.5 ]
#

execute as @e[type=text_display,tag=switch.finale.numeral,tag=switch.finale.column_0] run data merge entity @s {start_interpolation:-1,interpolation_duration:6,transformation:{translation:[0f,0f,0f],scale:[30f,30f,30f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=block_display,tag=switch.finale.shard,tag=switch.finale.column_0]

