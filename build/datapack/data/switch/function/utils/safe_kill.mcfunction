
#> switch:utils/safe_kill
#
# @executed	as @e[type=#minecraft:boat]
#
# @within	switch:modes/boat_race/second [ as @e[type=#minecraft:boat] ]
#			switch:modes/infected/secrets/area_51/giant [ positioned 53 105 2104 & as @e[tag=switch.giant,distance=..100] ]
#			switch:modes/infected/secrets/area_51/slime [ positioned 92 122 2087 & as @e[type=slime,distance=..500] ]
#			switch:modes/minigolf/stop [ as @e[tag=golf_ball.base] ]
#			switch:modes/pitch_creep/second [ at @n[type=marker,tag=switch.selected_map] & as @e[type=creeper,distance=..100] ]
#			switch:modes/race/finished [ as @e[tag=switch.vehicle,predicate=switch:have_temp_player_passenger] ]
#			switch:modes/race/process_end [ as @e[tag=switch.vehicle] ]
#			switch:modes/race/process_end [ as @e[tag=switch.checkpoint] ]
#			switch:modes/race/stop [ as @e[tag=switch.vehicle] ]
#			switch:modes/race/stop [ as @e[tag=switch.checkpoint] ]
#			switch:modes/sheepwars/process_end
#			switch:modes/sheepwars/tick [ as @e[type=!player,tag=!...,predicate=switch:between/100_and_110] ]
#			switch:modes/shoot_da_sheep/sheep_tick
#			switch:engine/start_state [ as @e[type=!player,tag=!...] ]
#			switch:engine/launch_game/launch [ as @e[type=!player,tag=!...] ]
#			switch:engine/stop [ as @e[type=!player,tag=!...] ]
#

execute on passengers run ride @s[type=player] dismount
execute at @s run tp @s 0 -10000 0
kill @s

