
#> switch:competitive/gather
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/open
#			switch:competitive/engine_start
#			switch:competitive/intermission
#			switch:competitive/results
#			switch:competitive/auction/leave
#

execute as @a[tag=!detached] run function switch:competitive/arrive
execute in switch:game store success score #spread switch.competitive run spreadplayers 0 -1994 1.5 5 under 101 false @a[tag=!detached]
execute if score #spread switch.competitive matches 0 in switch:game run spreadplayers 0 -1996 1.5 10 under 101 false @a[tag=!detached]
execute as @a[tag=!detached] at @s run tp @s ~ ~ ~ 180 0

