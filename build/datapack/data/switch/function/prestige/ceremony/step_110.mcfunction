
#> switch:prestige/ceremony/step_110
#
# @within	switch:prestige/ceremony/tick
#

execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 0.5 0.7937
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.bass ambient @s ~ ~ ~ 0.8 0.7937
scoreboard players add #ceremony_step switch.data 1

