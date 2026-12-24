
#> switch:competitive/details/place_bar
#
# @executed	as @n[type=block_display,tag=switch.details.new]
#
# @within	switch:competitive/details/bar_8 [ as @n[type=block_display,tag=switch.details.new] ]
#			switch:competitive/details/bar_16 [ as @n[type=block_display,tag=switch.details.new] ]
#			switch:competitive/details/bar_24 [ as @n[type=block_display,tag=switch.details.new] ]
#

tag @s remove switch.details.new
scoreboard players operation @s switch.competitive.key = #length switch.competitive
execute store result entity @s transformation.translation[0] float 0.001 run scoreboard players get #from switch.competitive

