
#> switch:modes/pitch_creep/process_end
#
# @within	switch:modes/_common/process_end/stage
#			switch:modes/pitch_creep/tick
#

scoreboard players add #process_end switch.data 1
function switch:modes/_common/process_end/grace

execute if score #process_end switch.data matches 1 as @a[tag=!detached,scores={switch.alive=1..}] at @s run function switch:engine/add_win
execute if score #process_end switch.data matches 1 unless score #test_mode switch.data matches 1 run advancement grant @a[tag=!detached,scores={switch.alive=1..,switch.temp.shot=0}] only switch:visible/59
function switch:modes/pitch_creep/translations/process_end
execute if score #process_end switch.data = #end_at switch.data as @a[tag=!detached,sort=random] run gamemode spectator @s
execute if score #process_end switch.data = #end_at switch.data as @a[tag=!detached,sort=random] run function switch:modes/pitch_creep/death
execute if score #process_end switch.data = #end_at switch.data as @a[tag=!detached] run function switch:player/trigger/rating/print_current_game

execute if score #process_end switch.data matches 200 run function switch:engine/restart

