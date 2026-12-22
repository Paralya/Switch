
#> switch:competitive/reveal/rows/grow
#
# @executed	as @e[type=item_display,tag=switch.reveal.thrown] & at @s
#
# @within	switch:competitive/reveal/rows/update
#

data merge entity @s {start_interpolation:0,interpolation_duration:4}
execute store result entity @s transformation.scale[0] float 0.018000 run scoreboard players get #width switch.competitive

