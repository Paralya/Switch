
#> switch:competitive/board/grow_16_0
#
# @within	switch:competitive/board/draw_16 5t replace [ scheduled ]
#

execute as @e[type=block_display,tag=switch.competitive.board.bar] run data merge entity @s {start_interpolation:0,interpolation_duration:4}
execute as @e[type=block_display,tag=switch.competitive.board.bar] store result entity @s transformation.scale[0] float 0.002010 run scoreboard players get @s switch.competitive.key
schedule function switch:competitive/board/grow_16_1 4t replace

