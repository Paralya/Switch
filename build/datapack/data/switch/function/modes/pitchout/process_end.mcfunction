
#> switch:modes/pitchout/process_end
#
# @within	switch:modes/_common/process_end/stage
#			switch:modes/pitchout/tick
#

scoreboard players add #process_end switch.data 1
function switch:modes/_common/process_end/grace

execute if score #process_end switch.data matches 1 if score #remaining_players switch.data matches 1 as @a[tag=!detached,scores={switch.alive=1..}] at @s run function switch:engine/add_win
execute if score #process_end switch.data matches 1 if score #remaining_players switch.data matches 1 unless score #test_mode switch.data matches 1 as @a[tag=!detached,scores={switch.alive=3..}] run advancement grant @s only switch:visible/7
function switch:modes/pitchout/translations/process_end
execute if score #process_end switch.data = #end_at switch.data as @a[tag=!detached,sort=random] run function switch:modes/pitchout/joined
execute if score #process_end switch.data = #end_at switch.data as @a[tag=!detached] run function switch:player/trigger/rating/print_current_game

execute if score #process_end switch.data matches 199 run gamerule minecraft:show_death_messages false
execute if score #process_end switch.data matches 199 as @a[tag=!detached] at @s run spawnpoint @s ~ ~ ~
execute if score #process_end switch.data matches 199 run kill @a[tag=!detached]
execute if score #process_end switch.data matches 200 run function switch:engine/restart

