
#> switch:modes/protect_the_king/process_end
#
# @within	switch:modes/_common/process_end/stage
#			switch:modes/protect_the_king/tick
#

scoreboard players add #process_end switch.data 1
execute if score #process_end switch.data matches 1 unless score #kings switch.data matches 1 run function switch:modes/_common/recap/show
execute if score #process_end switch.data matches 1 run function switch:modes/protect_the_king/translations/no_winner
function switch:modes/_common/process_end/grace
execute if score #process_end switch.data = #end_at switch.data as @a[tag=!detached] run function switch:player/trigger/rating/print_current_game

# Obligatoire
execute if score #process_end switch.data matches 200 run function switch:engine/restart

