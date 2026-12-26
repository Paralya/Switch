
#> switch:sounds/flag/stolen/others
#
# @executed	as @e[type=item_display,tag=switch.flag,sort=random] & at @s & positioned ~ ~ ~
#
# @within	switch:sounds/flag/stolen
#

execute as @a[tag=!detached,tag=!switch.sounds.flag_owner] at @s run playsound item.armor.equip_leather ambient @s ~ ~ ~ 1 1.2
execute as @a[tag=!detached,tag=!switch.sounds.flag_owner] at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 0.9 0.7071
schedule function switch:sounds/flag/stolen/others/2 2t
schedule function switch:sounds/flag/stolen/others/4 4t
schedule function switch:sounds/flag/stolen/others/6 6t

