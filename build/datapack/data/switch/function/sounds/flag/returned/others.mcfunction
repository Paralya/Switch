
#> switch:sounds/flag/returned/others
#
# @executed	as @e[type=item_display,tag=switch.flag,sort=random] & at @s & positioned ~ ~ ~
#
# @within	switch:sounds/flag/returned
#

execute as @a[tag=!detached,tag=!switch.sounds.flag_owner] at @s run playsound block.note_block.bass ambient @s ~ ~ ~ 1 1.0595
schedule function switch:sounds/flag/returned/others/4 4t

