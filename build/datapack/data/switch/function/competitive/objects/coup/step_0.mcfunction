
#> switch:competitive/objects/coup/step_0
#
# @within	switch:competitive/objects/coup/tick
#

execute as @a[tag=!detached] at @s run playsound item.goat_horn.sound.6 ambient @s ~ ~ ~ 1 0.8
execute as @a[tag=!detached] at @s run playsound entity.lightning_bolt.thunder ambient @s ~ ~ ~ 0.5 0.7
scoreboard players add #coup_step switch.data 1

