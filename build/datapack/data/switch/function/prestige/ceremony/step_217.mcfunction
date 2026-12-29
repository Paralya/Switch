
#> switch:prestige/ceremony/step_217
#
# @within	switch:prestige/ceremony/tick
#

execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 0.64 1.2599
scoreboard players add #ceremony_step switch.data 1

