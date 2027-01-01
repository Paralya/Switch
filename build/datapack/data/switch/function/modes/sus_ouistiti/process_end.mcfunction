
#> switch:modes/sus_ouistiti/process_end
#
# @within	switch:modes/_common/process_end/stage
#			switch:modes/sus_ouistiti/tick
#

function switch:modes/_common/process_end/winner_by_health
execute unless score #test_mode switch.data matches 1 if score #process_end switch.data matches 1 if score #remaining_players switch.data matches 1 as @a[tag=!detached,gamemode=adventure] unless score @s switch.temp.fireworks_used matches 1.. run advancement grant @s only switch:visible/109

execute if score #process_end switch.data matches 200 run function switch:engine/restart

