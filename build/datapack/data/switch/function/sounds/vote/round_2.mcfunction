
#> switch:sounds/vote/round_2
#
# @within	switch:engine/voting_time/group_vote
#

execute as @a[tag=!detached] at @s run playsound block.note_block.chime ambient @s ~ ~ ~ 0.8 0.5297
schedule function switch:sounds/vote/round_2/3 3t
schedule function switch:sounds/vote/round_2/6 6t

