
#> switch:competitive/reveal/winner/step_10
#
# @within	switch:competitive/reveal/winner/tick
#

execute as @a[tag=!detached] at @s run playsound minecraft:block.note_block.bell ambient @s ~ ~ ~ 0.8 0.667
execute as @a[tag=!detached] at @s run playsound minecraft:block.note_block.harp ambient @s ~ ~ ~ 0.8 0.667
execute as @a[tag=!detached] at @s run playsound minecraft:block.note_block.bell ambient @s ~ ~ ~ 0.8 0.841
execute as @a[tag=!detached] at @s run playsound minecraft:block.note_block.harp ambient @s ~ ~ ~ 0.8 0.841
execute as @a[tag=!detached] at @s run playsound minecraft:block.note_block.bell ambient @s ~ ~ ~ 0.8 1.000
execute as @a[tag=!detached] at @s run playsound minecraft:block.note_block.harp ambient @s ~ ~ ~ 0.8 1.000
execute as @a[tag=!detached] at @s run playsound minecraft:block.note_block.bell ambient @s ~ ~ ~ 0.8 1.335
execute as @a[tag=!detached] at @s run playsound minecraft:block.note_block.harp ambient @s ~ ~ ~ 0.8 1.335
scoreboard players add #reveal_winner_step switch.data 1

