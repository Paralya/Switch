
#> switch:modes/murder_mystery/process_end
#
# @within	switch:modes/_common/process_end/stage
#			switch:modes/murder_mystery/tick
#

# Mise en spectateur
scoreboard players add #process_end switch.data 1
execute if score #process_end switch.data matches 1 run team leave @a[tag=!detached]
execute if score #process_end switch.data matches 1 as @a[tag=!detached] run gamemode spectator @s
execute if score #process_end switch.data matches 1 as @a[tag=!detached] run function switch:player/trigger/rating/print_current_game

# Obligatoire
execute if score #process_end switch.data matches 200 run function switch:engine/restart

