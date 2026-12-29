
#> switch:engine/launch_game/intro/step_5
#
# @within	switch:engine/launch_game/intro/tick
#

execute as @a[tag=!detached] unless score @s switch.intro_sound matches 1.. run scoreboard players set @s switch.intro_sound 3
scoreboard players add #intro_step switch.data 1

