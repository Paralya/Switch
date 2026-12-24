
#> switch:modes/one_shot/process_end
#
# @within	switch:modes/_common/process_end/stage
#			switch:modes/one_shot/tick
#

scoreboard players add #process_end switch.data 1
function switch:modes/_common/process_end/grace

# Reward the player(s) with the most kills (reaching #goal kills ends the game early, on timeout the current leader(s) win)
scoreboard players set #max_kills switch.data 0
execute if score #process_end switch.data matches 1 as @a[tag=!detached] run scoreboard players operation #max_kills switch.data > @s switch.temp.kills
execute if score #process_end switch.data matches 1 if score #max_kills switch.data matches 1.. as @a[tag=!detached] if score @s switch.temp.kills = #max_kills switch.data at @s run function switch:engine/add_win
execute unless score #squads switch.competitive matches 1 run function switch:modes/one_shot/translations/process_end
execute if score #process_end switch.data = #end_at switch.data as @a[tag=!detached] run gamemode spectator @s
execute if score #process_end switch.data = #end_at switch.data as @a[tag=!detached] run function switch:player/trigger/rating/print_current_game

execute if score #process_end switch.data matches 200 run function switch:engine/restart

