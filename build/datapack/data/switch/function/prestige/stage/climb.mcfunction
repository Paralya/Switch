
#> switch:prestige/stage/climb
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5
#
# @within	switch:prestige/stage/lift with storage switch:prestige stage
#
# @args		lift (unknown)
#

$execute as @e[type=mannequin,tag=switch.prestige.body,distance=..48] at @s run tp @s ~ ~$(lift) ~
$execute as @e[type=item_display,tag=switch.prestige.relic,distance=..48,tag=!switch.prestige.anchored] at @s run tp @s ~ ~$(lift) ~

