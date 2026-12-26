
#> switch:sounds/victory/others
#
# @within	switch:sounds/victory/play
#

execute as @a[tag=!detached,tag=!switch.end_winner] at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 0.8 0.8909
execute as @a[tag=!detached,tag=!switch.end_winner] at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 0.8 1.0595
schedule function switch:sounds/victory/others/4 4t
schedule function switch:sounds/victory/others/8 8t
schedule function switch:sounds/victory/others/12 12t

