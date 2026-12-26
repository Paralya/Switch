
#> switch:sounds/flag/stolen/owners
#
# @executed	as @e[type=item_display,tag=switch.flag,sort=random] & at @s & positioned ~ ~ ~
#
# @within	switch:sounds/flag/stolen
#

execute as @a[tag=!detached,tag=switch.sounds.flag_owner] at @s run playsound block.note_block.pling ambient @s ~ ~ ~ 0.8 1.1892
schedule function switch:sounds/flag/stolen/owners/3 3t
schedule function switch:sounds/flag/stolen/owners/6 6t
schedule function switch:sounds/flag/stolen/owners/9 9t

