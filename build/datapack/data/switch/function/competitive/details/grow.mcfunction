
#> switch:competitive/details/grow
#
# @executed	as @e[type=block_display,tag=switch.details.won]
#
# @within	switch:competitive/details/part_0 [ as @e[type=block_display,tag=switch.details.won] ]
#			switch:competitive/details/part_1 [ as @e[type=block_display,tag=switch.details.taken] ]
#			switch:competitive/details/part_2 [ as @e[type=block_display,tag=switch.details.purchased] ]
#			switch:competitive/details/part_3 [ as @e[type=block_display,tag=switch.details.converted] ]
#			switch:competitive/details/part_4 [ as @e[type=block_display,tag=switch.details.lost] ]
#

data merge entity @s {start_interpolation:0,interpolation_duration:24}
execute store result entity @s transformation.scale[0] float 0.001 run scoreboard players get @s switch.competitive.key

