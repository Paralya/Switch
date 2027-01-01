
#> switch:modes/_common/process_end/grace
#
# @within	switch:modes/_common/process_end/last_survivor
#			switch:modes/_common/process_end/spectate_only
#			switch:modes/_common/process_end/winner_by_health
#			switch:modes/beat_the_kings/process_end
#			switch:modes/block_party/process_end
#			switch:modes/boat_race/process_end
#			switch:modes/bombardement/process_end
#			switch:modes/call_of_duty/process_end
#			switch:modes/capture_the_flag/process_end
#			switch:modes/coin_chaser/process_end
#			switch:modes/creeper_apocalypse/process_end
#			switch:modes/de_a_coudre/process_end
#			switch:modes/feed_fast/process_end
#			switch:modes/fireblast/process_end
#			switch:modes/fish_fight/process_end
#			switch:modes/gay_shooter/process_end
#			switch:modes/infected/process_end
#			switch:modes/laser_game/process_end
#			switch:modes/minigolf/process_end
#			switch:modes/mlg_a_coudre/process_end
#			switch:modes/moutron/process_end
#			switch:modes/murder_mystery/process_end
#			switch:modes/one_shot/process_end
#			switch:modes/panic_chase/process_end
#			switch:modes/pitch_creep/process_end
#			switch:modes/pitchout/process_end
#			switch:modes/protect_the_king/process_end
#			switch:modes/race/process_end
#			switch:modes/replicate_the_build/process_end
#			switch:modes/rush_the_flag/process_end
#			switch:modes/rush_the_point/process_end
#			switch:modes/sheepwars/process_end
#			switch:modes/shoot_da_sheep/process_end
#			switch:modes/simultaneous_jump/process_end
#			switch:modes/snowball_painter/process_end
#			switch:modes/spectres_game/process_end
#			switch:modes/spleef/process_end
#			switch:modes/thunder_spear/process_end
#			switch:modes/traitors_game/process_end
#			switch:modes/warden_escape/process_end
#

execute if score #process_end switch.data matches 1 run scoreboard players set #end_staged switch.data 1
execute if score #process_end switch.data matches 1 run scoreboard players set #end_at switch.data 1
execute if score #process_end switch.data matches 1 if score #remaining_players switch.data matches 1 run scoreboard players set #end_at switch.data 100
execute if score #process_end switch.data matches 1 if score #end_at switch.data matches 1 run function switch:sounds/time_up/bell

