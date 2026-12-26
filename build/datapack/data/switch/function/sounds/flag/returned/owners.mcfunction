
#> switch:sounds/flag/returned/owners
#
# @executed	as @e[type=item_display,tag=switch.flag,sort=random] & at @s & positioned ~ ~ ~
#
# @within	switch:sounds/flag/returned
#

execute as @a[tag=!detached,tag=switch.sounds.flag_owner] at @s run playsound block.note_block.chime ambient @s ~ ~ ~ 0.8 0.7071
schedule function switch:sounds/flag/returned/owners/3 3t

