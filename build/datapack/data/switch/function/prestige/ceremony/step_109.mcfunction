
#> switch:prestige/ceremony/step_109
#
# @within	switch:prestige/ceremony/tick
#

execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 0.6 2.0
scoreboard players add #ceremony_step switch.data 1

