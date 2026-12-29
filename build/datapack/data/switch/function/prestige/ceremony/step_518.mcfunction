
#> switch:prestige/ceremony/step_518
#
# @within	switch:prestige/ceremony/tick
#

execute if score #level switch.data matches 3.. run execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.bell ambient @s ~ ~ ~ 0.9 1.0
scoreboard players add #ceremony_step switch.data 1

