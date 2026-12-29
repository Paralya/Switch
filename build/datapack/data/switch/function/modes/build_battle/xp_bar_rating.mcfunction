
#> switch:modes/build_battle/xp_bar_rating
#
# @executed	in switch:build_battle
#
# @within	switch:modes/build_battle/rating_time/second
#

scoreboard players set #divide switch.data 10000
function switch:modes/_common/xp_bar/time {points_score:"#remaining_time",levels_score:"#remaining_time"}

