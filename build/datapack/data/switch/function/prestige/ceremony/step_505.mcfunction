
#> switch:prestige/ceremony/step_505
#
# @within	switch:prestige/ceremony/tick
#

execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.45 0.7071
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.45 0.8909
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.45 1.0595
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.bass ambient @s ~ ~ ~ 1 0.7071
scoreboard players add #ceremony_step switch.data 1

