
#> switch:cosmetics/hats/clear_inventory
#
# @executed	as @a[tag=!detached,gamemode=adventure]
#
# @within	switch:modes/block_party/core/pick_random_art [ as @a[tag=!detached,gamemode=adventure] ]
#			switch:modes/build_battle/preparation/check_player_vote
#			switch:modes/build_battle/preparation/display_themes
#			switch:modes/build_battle/preparation/second [ as @a[tag=!detached] ]
#			switch:modes/build_battle/rating_time/set_inventory
#			switch:modes/build_battle/rating_time/start [ as @a[tag=!detached] ]
#			switch:modes/build_battle/back_to_plot
#			switch:modes/build_battle/building_time/start [ as @a[tag=!detached] ]
#			switch:modes/mlg_a_coudre/next_player_teleport
#			switch:modes/replicate_the_build/round/3 [ as @a[tag=!detached] ]
#			switch:modes/replicate_the_build/round/4_end [ as @a[tag=!detached] ]
#			switch:modes/simultaneous_jump/teleport
#

clear @s
execute if entity @s[gamemode=!spectator] run function switch:cosmetics/hats/wear

