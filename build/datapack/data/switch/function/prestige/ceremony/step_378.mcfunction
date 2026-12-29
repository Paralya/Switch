
#> switch:prestige/ceremony/step_378
#
# @within	switch:prestige/ceremony/tick
#

execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 0.7 0.63
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.bass ambient @s ~ ~ ~ 1 0.63
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.basedrum ambient @s ~ ~ ~ 0.8 0.5
scoreboard players add #ceremony_step switch.data 1

