
#> switch:prestige/stage/spin
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5
#
# @within	switch:prestige/stage/tick with storage switch:prestige stage
#
# @args		spin (unknown)
#

$execute as @e[type=item_display,tag=switch.prestige.relic,distance=..48] at @s run rotate @s ~$(spin) ~

