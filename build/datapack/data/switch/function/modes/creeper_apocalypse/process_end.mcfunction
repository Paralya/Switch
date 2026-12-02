
#> switch:modes/creeper_apocalypse/process_end
#
# @within	switch:modes/_common/process_end/stage
#			switch:modes/creeper_apocalypse/tick
#

scoreboard players add #process_end switch.data 1
function switch:modes/_common/process_end/grace

execute if score #process_end switch.data matches 1 as @a[tag=!detached,scores={switch.alive=1..}] at @s run function switch:engine/add_win
function switch:translations/common/process_end_survivors
execute if score #process_end switch.data matches 1 unless score #test_mode switch.data matches 1 as @a[tag=!detached,scores={switch.alive=1..,switch.temp.ocelot=1}] run advancement grant @s only switch:visible/25
execute if score #process_end switch.data = #end_at switch.data as @a[tag=!detached] run gamemode spectator @s
execute if score #process_end switch.data = #end_at switch.data run function switch:utils/tp_far_to_map
execute if score #process_end switch.data = #end_at switch.data as @a[tag=!detached] run function switch:utils/to_spectator
execute if score #process_end switch.data = #end_at switch.data as @a[tag=!detached] run function switch:player/trigger/rating/print_current_game

# Obligatoire
execute if score #process_end switch.data matches 200 run function switch:engine/restart

