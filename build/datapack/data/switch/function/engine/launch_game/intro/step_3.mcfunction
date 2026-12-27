
#> switch:engine/launch_game/intro/step_3
#
# @within	switch:engine/launch_game/intro/tick
#

execute if score #intro_rules switch.data matches 2.. run scoreboard players set @a[tag=!detached] switch.intro_sound 2
scoreboard players add #intro_step switch.data 1

