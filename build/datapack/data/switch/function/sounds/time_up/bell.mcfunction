
#> switch:sounds/time_up/bell
#
# @within	switch:modes/_common/process_end/grace
#

execute as @a[tag=!detached] at @s run playsound block.bell.use ambient @s ~ ~ ~ 1 1.3
schedule function switch:sounds/time_up/bell/5 5t
schedule function switch:sounds/time_up/bell/10 10t

