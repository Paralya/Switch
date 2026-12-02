
#> switch:modes/mlg_a_coudre/process_end
#
# @within	switch:modes/_common/process_end/stage
#			switch:modes/mlg_a_coudre/tick
#

scoreboard players add #process_end switch.data 1
function switch:modes/_common/process_end/grace

execute if score #process_end switch.data matches 1 if score #position switch.data matches 1 as @a[tag=!detached,scores={switch.temp.lives=1..}] at @s run function switch:engine/add_win
function switch:modes/mlg_a_coudre/translations/process_end
execute if score #process_end switch.data matches 1 run scoreboard players reset @a[tag=!detached] switch.temp.lives
execute if score #process_end switch.data = #end_at switch.data as @a[tag=!detached] run function switch:modes/mlg_a_coudre/death
execute if score #process_end switch.data = #end_at switch.data as @a[tag=!detached] run function switch:player/trigger/rating/print_current_game

execute if score #process_end switch.data matches 200 run function switch:engine/restart

