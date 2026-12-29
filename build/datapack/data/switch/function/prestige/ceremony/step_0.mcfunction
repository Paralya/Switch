
#> switch:prestige/ceremony/step_0
#
# @within	switch:prestige/ceremony/tick
#

execute as @a[tag=switch.prestige.viewer] at @s unless dimension minecraft:overworld run function switch:prestige/ceremony/viewer/seat
execute in minecraft:overworld run tp @a[tag=switch.prestige.seated] 0.5 69 0.5 0 0

scoreboard players add #ceremony_step switch.data 1

