
#> switch:prestige/ceremony/step_450
#
# @within	switch:prestige/ceremony/tick
#

execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 0.9 1.7818
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.bass ambient @s ~ ~ ~ 1 0.5946
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.basedrum ambient @s ~ ~ ~ 1 0.5
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.snare ambient @s ~ ~ ~ 0.5 0.8909
scoreboard players add #ceremony_step switch.data 1

