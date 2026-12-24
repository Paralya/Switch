
#> switch:modes/_common/hear_creeper_boom
#
# @executed	as @a[tag=!detached,distance=..16]
#
# @within	switch:modes/_common/creeper_boom [ as @a[tag=!detached,distance=..16] ]
#

scoreboard players operation @s switch.next_boom = #now switch.data
scoreboard players add @s switch.next_boom 7
playsound switch:explosion hostile @s ~ ~ ~ 0.5

