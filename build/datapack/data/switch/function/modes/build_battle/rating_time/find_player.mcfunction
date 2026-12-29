
#> switch:modes/build_battle/rating_time/find_player
#
# @executed	in switch:build_battle
#
# @within	switch:modes/build_battle/rating_time/start 1t replace [ scheduled ]
#			switch:modes/build_battle/rating_time/time_up
#

# Players back in the lobby who built nothing have nothing to show
execute if score #build_battle_state switch.data matches 2 as @a[tag=detached,scores={switch.temp.to_rate=1}] run function switch:modes/build_battle/rating_time/skip_empty_plot

# Execute as a random player that has not been rated yet
execute if score #build_battle_state switch.data matches 2 as @r[scores={switch.temp.to_rate=1}] run function switch:modes/build_battle/rating_time/choose_player

