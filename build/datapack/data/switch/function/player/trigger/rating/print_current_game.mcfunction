
#> switch:player/trigger/rating/print_current_game
#
# @executed	as @a[tag=!detached]
#
# @within	switch:modes/_common/process_end/last_survivor [ as @a[tag=!detached] ]
#			switch:modes/_common/process_end/spectate_only [ as @a[tag=!detached] ]
#			switch:modes/_common/process_end/winner_by_health [ as @a[tag=!detached] ]
#			switch:modes/beat_the_kings/process_end [ as @a[tag=!detached] ]
#			switch:modes/block_party/process_end [ as @a[tag=!detached] ]
#			switch:modes/boat_race/process_end [ as @a[tag=!detached] ]
#			switch:modes/bombardement/process_end [ as @a[tag=!detached] ]
#			switch:modes/build_battle/process_end [ as @a[tag=!detached] ]
#			switch:modes/call_of_duty/process_end [ as @a[tag=!detached] ]
#			switch:modes/capture_the_flag/process_end [ as @a[tag=!detached] ]
#			switch:modes/coin_chaser/process_end [ as @a[tag=!detached] ]
#			switch:modes/creeper_apocalypse/process_end [ as @a[tag=!detached] ]
#			switch:modes/de_a_coudre/process_end [ as @a[tag=!detached] ]
#			switch:modes/feed_fast/process_end [ as @a[tag=!detached] ]
#			switch:modes/fireblast/process_end [ as @a[tag=!detached] ]
#			switch:modes/fish_fight/process_end [ as @a[tag=!detached] ]
#			switch:modes/gay_shooter/process_end [ as @a[tag=!detached] ]
#			switch:modes/glassrunner/end/process_end [ as @a[tag=!detached] ]
#			switch:modes/infected/process_end [ as @a[tag=!detached] ]
#			switch:modes/laser_game/process_end [ as @a[tag=!detached] ]
#			switch:modes/minigolf/process_end [ as @a[tag=!detached] ]
#			switch:modes/mlg_a_coudre/process_end [ as @a[tag=!detached] ]
#			switch:modes/moutron/process_end [ as @a[tag=!detached] ]
#			switch:modes/murder_mystery/process_end [ as @a[tag=!detached] ]
#			switch:modes/one_shot/process_end [ as @a[tag=!detached] ]
#			switch:modes/panic_chase/process_end [ as @a[tag=!detached] ]
#			switch:modes/pitch_creep/process_end [ as @a[tag=!detached] ]
#			switch:modes/pitchout/process_end [ as @a[tag=!detached] ]
#			switch:modes/protect_the_king/process_end [ as @a[tag=!detached] ]
#			switch:modes/race/process_end [ as @a[tag=!detached] ]
#			switch:modes/replicate_the_build/process_end [ as @a[tag=!detached] ]
#			switch:modes/rush_the_flag/process_end [ as @a[tag=!detached] ]
#			switch:modes/rush_the_point/process_end [ as @a[tag=!detached] ]
#			switch:modes/sheepwars/process_end [ as @a[tag=!detached] ]
#			switch:modes/shoot_da_sheep/process_end [ as @a[tag=!detached] ]
#			switch:modes/simultaneous_jump/process_end [ as @a[tag=!detached] ]
#			switch:modes/snowball_painter/process_end [ as @a[tag=!detached] ]
#			switch:modes/spectres_game/process_end [ as @a[tag=!detached] ]
#			switch:modes/spleef/process_end [ as @a[tag=!detached] ]
#			switch:modes/thunder_spear/process_end [ as @a[tag=!detached] ]
#			switch:modes/traitors_game/process_end [ as @a[tag=!detached] ]
#			switch:modes/warden_escape/process_end [ as @a[tag=!detached] ]
#

scoreboard players operation @s switch.trigger.rating = #current_game_index switch.data
scoreboard players operation @s switch.trigger.rating *= #100 switch.data
function switch:player/trigger/main

