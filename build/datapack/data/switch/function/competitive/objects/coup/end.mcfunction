
#> switch:competitive/objects/coup/end
#
# @within	switch:modes/_coupdetat/process_end
#

execute unless score #detect_end switch.data matches 1 run return run function switch:engine/restart

# Back to the state of a vote whose winner is known
function switch:engine/disable
gamerule minecraft:send_command_feedback false
scoreboard players set #engine_state switch.data 2
scoreboard players set #voting_timer switch.data -1
data modify storage switch:main current_game set from storage switch:competitive coup.id
data modify storage switch:main current_game_name set from storage switch:competitive coup.name_fr
data remove storage switch:main current_variant
data modify storage switch:main current_variant set from storage switch:competitive coup.variant
data modify storage switch:competitive last set from storage switch:competitive coup.key
function switch:competitive/vote/keep_group with storage switch:main
function switch:engine/group_index with storage switch:main
function switch:engine/launch_game/transition

