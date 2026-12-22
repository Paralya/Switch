
#> switch:competitive/board/grow_8
#
# @within	switch:competitive/board/draw_8 5t replace [ scheduled ]
#

execute as @e[type=block_display,tag=switch.competitive.board.bar] run data merge entity @s {start_interpolation:0,interpolation_duration:40}
execute as @e[type=block_display,tag=switch.competitive.board.bar] store result entity @s transformation.scale[0] float 0.018000 run scoreboard players get @s switch.competitive.key

