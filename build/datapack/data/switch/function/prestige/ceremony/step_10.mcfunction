
#> switch:prestige/ceremony/step_10
#
# @within	switch:prestige/ceremony/tick
#

execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 0.55 1.1892
scoreboard players add #ceremony_step switch.data 1

