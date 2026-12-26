
#> switch:sounds/flag/captured/others
#
# @executed	positioned ~ ~-2 ~
#
# @within	switch:sounds/flag/captured
#

execute as @a[tag=!detached,tag=!switch.sounds.flag_owner] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.7 1.0595
schedule function switch:sounds/flag/captured/others/2 2t
schedule function switch:sounds/flag/captured/others/4 4t
schedule function switch:sounds/flag/captured/others/8 8t
schedule function switch:sounds/flag/captured/others/10 10t
schedule function switch:sounds/flag/captured/others/12 12t

