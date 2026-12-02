
#> switch:modes/spectres_game/process_end
#
# @within	switch:modes/_common/process_end/stage
#			switch:modes/spectres_game/tick
#

scoreboard players add #process_end switch.data 1
function switch:modes/_common/process_end/grace

# Kill tout le monde
execute if score #process_end switch.data = #end_at switch.data as @a[tag=!detached,sort=random] run function switch:modes/spectres_game/death/player
execute if score #process_end switch.data = #end_at switch.data as @a[tag=!detached] run function switch:player/trigger/rating/print_current_game

# Obligatoire
execute if score #process_end switch.data matches 200 run function switch:engine/restart

