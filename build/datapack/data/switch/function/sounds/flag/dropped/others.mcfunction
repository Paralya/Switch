
#> switch:sounds/flag/dropped/others
#
# @executed	as @e[type=item_display,tag=switch.flag,sort=random] & at @s & positioned ~ ~ ~
#
# @within	switch:sounds/flag/dropped
#

execute as @a[tag=!detached,tag=!switch.sounds.flag_owner] at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 0.9 1.0595
schedule function switch:sounds/flag/dropped/others/3 3t

