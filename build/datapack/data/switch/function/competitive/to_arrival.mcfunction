
#> switch:competitive/to_arrival
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/arrive
#			switch:competitive/tick [ in switch:competitive & as @a[tag=!detached,gamemode=adventure,x=-300,y=-64,z=-300,dx=600,dy=70,dz=600] ]
#

execute in switch:competitive run tp @s 0.5 101 11.5 180 0
execute in switch:competitive run spreadplayers 0 11 1 4 under 104 false @s
execute at @s run tp @s ~ ~ ~ 180 0

