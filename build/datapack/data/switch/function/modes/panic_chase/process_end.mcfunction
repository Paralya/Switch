
#> switch:modes/panic_chase/process_end
#
# @within	switch:modes/_common/process_end/stage
#			switch:modes/panic_chase/tick
#

scoreboard players add #process_end switch.data 1

# Kill tout le monde
execute if score #process_end switch.data matches 1 as @a[tag=!detached,sort=random] run function switch:utils/classic_death
execute if score #process_end switch.data matches 1 as @a[tag=!detached] run function switch:player/trigger/rating/print_current_game

# Obligatoire
execute if score #process_end switch.data matches 200 run function switch:engine/restart

