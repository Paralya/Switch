
#> switch:modes/call_of_duty/tick
#
# @within	switch:modes/call_of_duty/calls/tick
#

execute if score #detect_end switch.data matches 1 run return run function switch:modes/call_of_duty/process_end
execute as @a[tag=detached,scores={mgs.mp.in_game=1}] run function #mgs:multiplayer/host/leave
execute unless entity @a[tag=!detached,tag=switch.in_map_intro] run function #mgs:multiplayer/host/begin

