
#> switch:modes/race/stop
#
# @within	switch:modes/race/calls/stop
#

execute at @e[tag=switch.checkpoint] run forceload remove ~ ~
execute at @e[tag=switch.effect_block] run forceload remove ~ ~
execute at @e[type=marker,tag=switch.start_line] run forceload remove ~ ~

# Safe kill karts and checkpoints
execute as @e[tag=switch.vehicle] run function switch:utils/safe_kill
execute as @e[tag=switch.checkpoint] run function switch:utils/safe_kill

schedule clear switch:modes/race/give_items
schedule clear switch:modes/race/post_load

function switch:modes/race/stop_cleanup

