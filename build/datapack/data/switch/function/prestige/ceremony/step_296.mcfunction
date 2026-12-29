
#> switch:prestige/ceremony/step_296
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 5 run execute as @a[tag=switch.prestige.seated] at @s run playsound block.chain.fall ambient @s ~ ~ ~ 1 0.7
scoreboard players add #ceremony_step switch.data 1

