
#> switch:competitive/to_arrival
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/arrive
#			switch:competitive/tick [ in switch:game & as @a[tag=!detached,gamemode=adventure,x=-300,y=-64,z=-2300,dx=600,dy=158,dz=600] ]
#

execute in switch:game run tp @s 0.5 101 -1988.5 180 0
execute in switch:game run spreadplayers 0 -1989 1 4 under 101 false @s
execute at @s run tp @s ~ ~ ~ 180 0

