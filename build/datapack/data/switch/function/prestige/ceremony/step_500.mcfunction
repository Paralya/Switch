
#> switch:prestige/ceremony/step_500
#
# @within	switch:prestige/ceremony/tick
#

execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.45 0.63
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.45 0.7937
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.45 0.9439
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.bass ambient @s ~ ~ ~ 1 0.63
scoreboard players add #ceremony_step switch.data 1

