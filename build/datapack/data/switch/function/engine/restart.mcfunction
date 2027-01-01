
#> switch:engine/restart
#
# @within	switch:modes/_common/process_end/last_survivor
#			switch:modes/_common/process_end/spectate_only
#			switch:modes/_coupdetat/process_end
#			switch:modes/beat_the_kings/process_end
#			switch:modes/block_party/process_end
#			switch:modes/block_party/core/pick_abort
#			switch:modes/boat_race/process_end
#			switch:modes/bombardement/process_end
#			switch:modes/build_battle/process_end
#			switch:modes/call_of_duty/process_end
#			switch:modes/capture_the_flag/process_end
#			switch:modes/castagne/process_end
#			switch:modes/cigogne/process_end
#			switch:modes/creeper_apocalypse/process_end
#			switch:modes/de_a_coudre/process_end
#			switch:modes/feed_fast/process_end
#			switch:modes/fireblast/process_end
#			switch:modes/fish_fight/process_end
#			switch:modes/gay_shooter/process_end
#			switch:modes/glassrunner/end/process_end
#			switch:modes/infected/process_end
#			switch:modes/laser_game/process_end
#			switch:modes/minigolf/process_end
#			switch:modes/mlg_a_coudre/process_end
#			switch:modes/moutron/process_end
#			switch:modes/murder_mystery/process_end
#			switch:modes/one_shot/process_end
#			switch:modes/panic_chase/process_end
#			switch:modes/pillars_of_fortune/process_end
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
#			switch:modes/sus_ouistiti/process_end
#			switch:modes/thunder_spear/process_end
#			switch:modes/traitors_game/process_end
#			switch:modes/warden_escape/process_end
#			switch:competitive/objects/coup/end
#

# For each player, update their stats storage, then sort player stats arrays
execute as @a run function switch:player/update_stats_storage/main
function switch:stats/async/sort_player_stats

# Stop the engine and launch stop signal
execute in switch:game run function switch:engine/stop

# Check if enough players
execute store result score #nb_attached switch.data if entity @a[tag=!detached]
execute unless score #state switch.competitive matches 1.. run function switch:engine/translations/restart

# Start the engine and launch start signal
execute in switch:game run function switch:engine/start

