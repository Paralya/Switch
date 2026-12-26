
#> switch:modes/build_battle/rating_time/second
#
# @executed	in switch:build_battle
#
# @within	switch:modes/build_battle/second
#

# Show Current theme
function switch:modes/build_battle/translations/rating_time/second

# Avoid build changes during rating time
execute at @e[tag=switch.marker_temp,limit=1] run place template switch:temp ~5 ~ ~5

## Rating
# Equipment
execute as @a[tag=!detached] run function switch:modes/build_battle/rating_time/check_inventory

## Timer
# Decrease remaining time
scoreboard players remove #remaining_time switch.data 1

# XP Bar
function switch:modes/build_battle/xp_bar_rating

# If the timer is equal to 0,
execute if score #remaining_time switch.data matches 0 run function switch:modes/build_battle/rating_time/time_up

