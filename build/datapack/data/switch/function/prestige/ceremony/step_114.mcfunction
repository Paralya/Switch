
#> switch:prestige/ceremony/step_114
#
# @within	switch:prestige/ceremony/tick
#

execute as @a[tag=switch.prestige.seated] at @s run function switch:prestige/ceremony/viewer/return
execute in minecraft:overworld positioned 0.5 69 0.5 run function switch:prestige/stage/clear

scoreboard players add #ceremony_step switch.data 1

