
#> switch:competitive/reveal/flight/ring_2
#
# @executed	as @e[type=item_display,tag=switch.reveal.thrown] & at @s
#
# @within	switch:competitive/reveal/flight/hit_2 with storage switch:competitive temp
#
# @args		sound (unknown)
#

$execute as @a[tag=!detached] at @s run playsound minecraft:block.note_block.didgeridoo ambient @s ~ ~ ~ 0.9 $(sound)

