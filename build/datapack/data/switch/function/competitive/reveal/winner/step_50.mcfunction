
#> switch:competitive/reveal/winner/step_50
#
# @within	switch:competitive/reveal/winner/tick
#

execute as @a[tag=!detached] at @s run playsound minecraft:block.note_block.bell ambient @s ~ ~ ~ 0.8 0.749
execute as @a[tag=!detached] at @s run playsound minecraft:block.note_block.harp ambient @s ~ ~ ~ 0.8 0.749
scoreboard players add #reveal_winner_step switch.data 1

