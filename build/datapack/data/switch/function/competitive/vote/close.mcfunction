
#> switch:competitive/vote/close
#
# @within	switch:competitive/vote/tick
#

scoreboard players set #voting_timer switch.data -1
schedule clear switch:engine/voting_time/schedule_message
function switch:engine/launch_game/main

# The launch reads the vote group of the game, which this vote never went through
data modify storage switch:competitive last set from storage switch:main current_game
execute if data storage switch:main current_variant run function switch:competitive/vote/keep_variant with storage switch:main
function switch:competitive/vote/keep_group with storage switch:main
function switch:engine/group_index with storage switch:main

