
#> switch:competitive/board/grow_8_1
#
# @within	switch:competitive/board/grow_8_0 4t replace [ scheduled ]
#

execute as @e[type=block_display,tag=switch.competitive.board.bar] run data merge entity @s {start_interpolation:0,interpolation_duration:4}
execute as @e[type=block_display,tag=switch.competitive.board.bar] store result entity @s transformation.scale[0] float 0.007583 run scoreboard players get @s switch.competitive.key
schedule function switch:competitive/board/grow_8_2 4t replace

