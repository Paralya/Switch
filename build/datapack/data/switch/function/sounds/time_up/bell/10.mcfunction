
#> switch:sounds/time_up/bell/10
#
# @within	switch:sounds/time_up/bell 10t [ scheduled ]
#

execute as @a[tag=!detached] at @s run playsound block.bell.use ambient @s ~ ~ ~ 1 1.3

