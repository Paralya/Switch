
#> switch:prestige/ceremony/step_96
#
# @within	switch:prestige/ceremony/tick
#

execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.bell ambient @s ~ ~ ~ 0.6 1.1892
scoreboard players add #ceremony_step switch.data 1

