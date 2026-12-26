
#> switch:sounds/victory/winners
#
# @within	switch:sounds/victory/play
#

execute as @a[tag=!detached,tag=switch.end_winner] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.7 1.0595
schedule function switch:sounds/victory/winners/2 2t
schedule function switch:sounds/victory/winners/4 4t
schedule function switch:sounds/victory/winners/6 6t
schedule function switch:sounds/victory/winners/12 12t
schedule function switch:sounds/victory/winners/14 14t
schedule function switch:sounds/victory/winners/16 16t
schedule function switch:sounds/victory/winners/18 18t

