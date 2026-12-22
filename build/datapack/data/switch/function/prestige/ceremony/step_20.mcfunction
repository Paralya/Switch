
#> switch:prestige/ceremony/step_20
#
# @within	switch:prestige/ceremony/tick
#

execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 0.65 1.8877
scoreboard players add #ceremony_step switch.data 1

