
#> switch:prestige/ceremony/step_545
#
# @within	switch:prestige/ceremony/tick
#

execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.55 1.1892
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.55 1.4983
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.55 1.7818
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.bass ambient @s ~ ~ ~ 1 0.5946
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.basedrum ambient @s ~ ~ ~ 1 0.5
scoreboard players add #ceremony_step switch.data 1

