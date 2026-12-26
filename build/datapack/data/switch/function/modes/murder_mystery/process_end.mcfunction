
#> switch:modes/murder_mystery/process_end
#
# @within	switch:modes/_common/process_end/stage
#			switch:modes/murder_mystery/tick
#

# Mise en spectateur
scoreboard players add #process_end switch.data 1
function switch:modes/_common/process_end/grace
execute if score #process_end switch.data matches 1 run function switch:modes/_common/recap/show
execute if score #process_end switch.data matches 1 run function switch:prestige/team/leave_mode
execute if score #process_end switch.data = #end_at switch.data as @a[tag=!detached] run gamemode spectator @s
execute if score #process_end switch.data = #end_at switch.data as @a[tag=!detached] run function switch:player/trigger/rating/print_current_game

# Obligatoire
execute if score #process_end switch.data matches 200 run function switch:engine/restart

