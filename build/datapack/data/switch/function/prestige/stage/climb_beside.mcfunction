
#> switch:prestige/stage/climb_beside
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5
#
# @within	switch:prestige/stage/climb_apart with storage switch:prestige stage
#
# @args		slot (unknown)
#			x (unknown)
#			lift (unknown)
#			z (unknown)
#

$execute as @e[type=mannequin,tag=switch.prestige.body,distance=..48,scores={switch.prestige.slot=$(slot)},limit=1] at @s run tp @s ~$(x) ~$(lift) ~$(z)
$execute as @e[type=item_display,tag=switch.prestige.relic,distance=..48,scores={switch.prestige.slot=$(slot)}] at @s run tp @s ~$(x) ~$(lift) ~$(z)

