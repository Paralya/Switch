
#> switch:competitive/reveal/flight/ring_3
#
# @executed	as @e[type=item_display,tag=switch.reveal.thrown] & at @s
#
# @within	switch:competitive/reveal/flight/hit_3 with storage switch:competitive temp
#

execute as @a[tag=!detached] at @s run playsound minecraft:entity.firework_rocket.large_blast ambient @s ~ ~ ~ 1 1

