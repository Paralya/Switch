
#> switch:prestige/ceremony/step_544
#
# @within	switch:prestige/ceremony/tick
#

execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.55 1.0595
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.55 1.3348
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.55 1.5874
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.bass ambient @s ~ ~ ~ 1 0.5297
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.basedrum ambient @s ~ ~ ~ 1 0.5
scoreboard players add #ceremony_step switch.data 1

