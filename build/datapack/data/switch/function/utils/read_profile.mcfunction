
#> switch:utils/read_profile
#
# @executed	as @a[tag=!detached,sort=random] & at @s
#
# @within	switch:modes/beat_the_kings/roles/main
#			switch:modes/block_party/record_runner_up
#			switch:modes/block_party/record_save
#			switch:modes/bombardement/record_runner_up
#			switch:modes/bombardement/record_save
#			switch:modes/build_battle/rating_time/save_build [ as @p[scores={switch.temp.to_rate=2}] ]
#			switch:modes/capture_the_flag/roles/main
#			switch:modes/feed_fast/record_holder
#			switch:modes/minigolf/record_save
#			switch:modes/murder_mystery/kill_player
#			switch:modes/race/record_save
#			switch:modes/rush_the_point/roles/main
#			switch:modes/spectres_game/roles/main
#			switch:modes/traitors_game/roles/main
#			switch:player/jump_timer/finish
#			switch:player/trigger/rating/action
#			switch:player/tutorial/second
#			switch:player/update_stats_storage/main
#			switch:player/username_change/check
#			switch:advancements/update_percentages
#			switch:welcome/scenes/dodge/start
#			switch:welcome/scenes/dig/start
#			switch:welcome/scenes/shoot/start
#			switch:welcome/scenes/betray/start
#			switch:welcome/scenes/pillars/start
#			switch:welcome/scenes/survive/start
#			switch:competitive/name
#

execute in minecraft:overworld run setblock 0 13 0 yellow_shulker_box
execute in minecraft:overworld run loot replace block 0 13 0 container.0 loot switch:get_username
execute in minecraft:overworld run data modify storage switch:temp profile set from block 0 13 0 Items[0].components."minecraft:profile"
execute in minecraft:overworld run setblock 0 13 0 air

