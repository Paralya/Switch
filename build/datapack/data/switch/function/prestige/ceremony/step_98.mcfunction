
#> switch:prestige/ceremony/step_98
#
# @within	switch:prestige/ceremony/tick
#

execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.bell ambient @s ~ ~ ~ 0.6 2.0
scoreboard players add #ceremony_step switch.data 1

