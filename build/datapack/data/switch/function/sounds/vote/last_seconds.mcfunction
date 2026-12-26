
#> switch:sounds/vote/last_seconds
#
# @within	switch:engine/voting_time/tick
#

execute if score #voting_timer switch.data matches 98 run execute as @a[tag=!detached] at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 1 0.8909
execute if score #voting_timer switch.data matches 79 run execute as @a[tag=!detached] at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 1 0.9439
execute if score #voting_timer switch.data matches 59 run execute as @a[tag=!detached] at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 1 1.0595
execute if score #voting_timer switch.data matches 39 run execute as @a[tag=!detached] at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 1 1.1892
execute if score #voting_timer switch.data matches 19 run execute as @a[tag=!detached] at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 1 1.3348

