
#> switch:modes/build_battle/preparation/second
#
# @executed	in switch:build_battle
#
# @within	switch:modes/build_battle/second
#

# XP Bar
function switch:modes/build_battle/xp_bar_preparation
execute as @a[tag=!detached] run function switch:cosmetics/hats/clear_inventory

# Start the building time when the voting time is over
execute if score #build_battle_seconds switch.data matches 0.. run function switch:modes/build_battle/building_time/start

