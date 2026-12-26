
#> switch:sounds/vote/round_1
#
# @within	switch:engine/voting_time/main
#

execute as @a[tag=!detached] at @s run playsound block.note_block.chime ambient @s ~ ~ ~ 0.8 0.5297
schedule function switch:sounds/vote/round_1/3 3t

