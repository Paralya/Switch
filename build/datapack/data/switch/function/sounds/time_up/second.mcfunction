
#> switch:sounds/time_up/second
#
# @within	switch:engine/signals/second
#

execute if score #remaining_time switch.data matches 10 run execute as @a[tag=!detached] at @s run playsound block.note_block.hat ambient @s ~ ~ ~ 1 1.1
execute if score #remaining_time switch.data matches 9 run execute as @a[tag=!detached] at @s run playsound block.note_block.hat ambient @s ~ ~ ~ 1 0.8
execute if score #remaining_time switch.data matches 8 run execute as @a[tag=!detached] at @s run playsound block.note_block.hat ambient @s ~ ~ ~ 1 1.1
execute if score #remaining_time switch.data matches 7 run execute as @a[tag=!detached] at @s run playsound block.note_block.hat ambient @s ~ ~ ~ 1 0.8
execute if score #remaining_time switch.data matches 6 run execute as @a[tag=!detached] at @s run playsound block.note_block.hat ambient @s ~ ~ ~ 1 1.1
execute if score #remaining_time switch.data matches 5 run execute as @a[tag=!detached] at @s run playsound block.note_block.hat ambient @s ~ ~ ~ 1 0.8
execute if score #remaining_time switch.data matches 4 run execute as @a[tag=!detached] at @s run playsound block.note_block.hat ambient @s ~ ~ ~ 1 1.1
execute if score #remaining_time switch.data matches 3 run execute as @a[tag=!detached] at @s run playsound block.note_block.hat ambient @s ~ ~ ~ 1 0.8
execute if score #remaining_time switch.data matches 2 run execute as @a[tag=!detached] at @s run playsound block.note_block.hat ambient @s ~ ~ ~ 1 1.1
execute if score #remaining_time switch.data matches 1 run execute as @a[tag=!detached] at @s run playsound block.note_block.hat ambient @s ~ ~ ~ 1 0.8
execute if score #remaining_time switch.data matches 5 run execute as @a[tag=!detached] at @s run playsound block.note_block.iron_xylophone ambient @s ~ ~ ~ 0.9 0.8909
execute if score #remaining_time switch.data matches 4 run execute as @a[tag=!detached] at @s run playsound block.note_block.iron_xylophone ambient @s ~ ~ ~ 0.9 0.9439
execute if score #remaining_time switch.data matches 3 run execute as @a[tag=!detached] at @s run playsound block.note_block.iron_xylophone ambient @s ~ ~ ~ 0.9 1.0595
execute if score #remaining_time switch.data matches 2 run execute as @a[tag=!detached] at @s run playsound block.note_block.iron_xylophone ambient @s ~ ~ ~ 0.9 1.1892
execute if score #remaining_time switch.data matches 1 run execute as @a[tag=!detached] at @s run playsound block.note_block.iron_xylophone ambient @s ~ ~ ~ 0.9 1.3348

