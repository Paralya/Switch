
#> switch:competitive/objects/coup/step_2
#
# @within	switch:competitive/objects/coup/tick
#

execute as @a[tag=!detached] at @s run playsound block.note_block.basedrum ambient @s ~ ~ ~ 1 0.6
scoreboard players add #coup_step switch.data 1

