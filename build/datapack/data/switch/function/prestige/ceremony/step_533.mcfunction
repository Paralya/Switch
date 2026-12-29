
#> switch:prestige/ceremony/step_533
#
# @within	switch:prestige/ceremony/tick
#

execute if score #level switch.data matches 9.. run execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.bell ambient @s ~ ~ ~ 0.9 1.7818
scoreboard players add #ceremony_step switch.data 1

