
#> switch:prestige/ceremony/step_549
#
# @within	switch:prestige/ceremony/tick
#

execute if score #level switch.data matches 6.. run execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.bell ambient @s ~ ~ ~ 0.6 0.7937
scoreboard players add #ceremony_step switch.data 1

