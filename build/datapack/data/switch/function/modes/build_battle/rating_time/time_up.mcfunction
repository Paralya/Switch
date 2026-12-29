
#> switch:modes/build_battle/rating_time/time_up
#
# @executed	in switch:build_battle
#
# @within	switch:modes/build_battle/rating_time/second
#

# Give its points to the build and save it
execute as @e[type=marker,tag=switch.marker_temp] run function switch:modes/build_battle/rating_time/give_points
execute as @e[type=marker,tag=switch.build_battle_save,limit=1] at @s run function switch:modes/build_battle/rating_time/save_build
tag @e[type=marker,tag=switch.marker_temp] remove switch.marker_temp

# Rate the next build, which sets the remaining time again, or end the game
function switch:modes/build_battle/rating_time/find_player
execute if score #remaining_time switch.data matches 0 run function switch:modes/build_battle/process_end

