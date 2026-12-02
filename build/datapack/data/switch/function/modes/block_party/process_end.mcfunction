
#> switch:modes/block_party/process_end
#
# @within	switch:modes/_common/process_end/stage
#			switch:modes/block_party/tick
#

scoreboard players add #process_end switch.data 1
function switch:modes/_common/process_end/grace

execute if score #process_end switch.data = #end_at switch.data as @a[tag=!detached] run function switch:player/trigger/rating/print_current_game
execute if score #process_end switch.data matches 1 if score #remaining_players switch.data matches 1 as @a[tag=!detached,gamemode=!spectator] at @s run function switch:engine/add_win
execute if score #process_end switch.data matches 1 if score #remaining_players switch.data matches 1 as @a[tag=!detached,gamemode=!spectator] run function switch:modes/block_party/record_save
function switch:translations/common/process_end_solo_winner

execute if score #process_end switch.data matches 200 run function switch:engine/restart

