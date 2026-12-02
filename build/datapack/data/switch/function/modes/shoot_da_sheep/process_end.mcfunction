
#> switch:modes/shoot_da_sheep/process_end
#
# @within	switch:modes/_common/process_end/stage
#			switch:modes/shoot_da_sheep/tick
#

scoreboard players add #process_end switch.data 1
function switch:modes/_common/process_end/grace

function switch:modes/_common/process_end/winner_by_points
execute if score #process_end switch.data matches 1 run clear @a[tag=!detached]
execute if score #process_end switch.data matches 1 run kill @e[type=arrow]
execute if score #process_end switch.data = #end_at switch.data as @a[tag=!detached] run gamemode spectator @s
execute if score #process_end switch.data = #end_at switch.data as @a[tag=!detached] run function switch:player/trigger/rating/print_current_game
execute if score #process_end switch.data matches 200 run function switch:engine/restart

