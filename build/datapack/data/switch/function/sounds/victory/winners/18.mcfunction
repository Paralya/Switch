
#> switch:sounds/victory/winners/18
#
# @within	switch:sounds/victory/winners 18t [ scheduled ]
#

execute as @a[tag=!detached,tag=switch.end_winner] at @s run playsound block.note_block.bell ambient @s ~ ~ ~ 0.5 1.4142
execute as @a[tag=!detached,tag=switch.end_winner] at @s run playsound entity.firework_rocket.twinkle ambient @s ~ ~ ~ 0.6 1

