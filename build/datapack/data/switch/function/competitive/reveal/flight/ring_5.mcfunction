
#> switch:competitive/reveal/flight/ring_5
#
# @executed	as @e[type=item_display,tag=switch.reveal.thrown] & at @s
#
# @within	switch:competitive/reveal/flight/hit_5 with storage switch:competitive temp
#

execute as @a[tag=!detached] at @s run playsound minecraft:item.shield.break ambient @s ~ ~ ~ 1 1

