
#> switch:competitive/ceremony/stage/settle_1
#
# @executed	in switch:competitive & positioned -3.5 118 -31.5
#
# @within	switch:competitive/ceremony/show_2/step_98 [ in switch:competitive & positioned -3.5 118 -31.5 ]
#			switch:competitive/ceremony/show_3/step_167 [ in switch:competitive & positioned -3.5 118 -31.5 ]
#

execute as @e[type=text_display,tag=switch.finale.numeral,tag=switch.finale.column_1] run data merge entity @s {start_interpolation:-1,interpolation_duration:6,transformation:{translation:[0f,0f,0f],scale:[19f,19f,19f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
kill @e[type=block_display,tag=switch.finale.shard,tag=switch.finale.column_1]

