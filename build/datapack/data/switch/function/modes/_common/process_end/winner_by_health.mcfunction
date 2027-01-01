
#> switch:modes/_common/process_end/winner_by_health
#
# @within	switch:modes/castagne/process_end
#			switch:modes/cigogne/process_end
#			switch:modes/pillars_of_fortune/process_end
#			switch:modes/sus_ouistiti/process_end
#

scoreboard players add #process_end switch.data 1
function switch:modes/_common/process_end/grace

execute if score #process_end switch.data matches 1 if score #remaining_players switch.data matches 1 as @r[tag=!detached,gamemode=!spectator,gamemode=!creative] run function switch:modes/_common/process_end/hearts
execute if score #process_end switch.data matches 1 if score #remaining_players switch.data matches 1 as @a[tag=!detached,gamemode=!spectator,gamemode=!creative] at @s run function switch:engine/add_win
execute unless score #squads switch.competitive matches 1 run function switch:translations/common/process_end_winner_health
execute if score #process_end switch.data = #end_at switch.data as @a[tag=!detached] run function switch:utils/to_spectator
execute if score #process_end switch.data = #end_at switch.data as @a[tag=!detached] run function switch:player/trigger/rating/print_current_game

