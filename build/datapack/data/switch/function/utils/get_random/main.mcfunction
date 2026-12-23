
#> switch:utils/get_random/main
#
# @within	switch:modes/block_party/core/pick_block
#			switch:modes/block_party/core/remake_list/shuffle
#			switch:modes/build_battle/preparation/get_random_theme
#			switch:modes/murder_mystery/percentage/_choose_from_list
#			switch:maps/find_map
#			switch:music/actions/random
#			switch:engine/launch_game/get_random_max
#			switch:engine/voting_time/group_vote
#			string in switch:devtools/profiling/content
#			switch:competitive/vote/draw
#			switch:competitive/auction/start
#

data modify storage switch:main temp set value {max:0}
scoreboard players operation #temp switch.data = #modulo_rand switch.data
scoreboard players remove #temp switch.data 1
execute if score #temp switch.data matches ..-1 run return fail
execute store result storage switch:main temp.max int 1 run scoreboard players get #temp switch.data
function switch:utils/get_random/macro with storage switch:main temp

