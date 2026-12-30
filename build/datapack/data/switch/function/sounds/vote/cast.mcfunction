
#> switch:sounds/vote/cast
#
# @executed	as @a[tag=!detached,scores={switch.temp.theme_vote=1}] & at @s
#
# @within	switch:modes/build_battle/building_time/vote_more_time
#			switch:modes/infected/refuse_first_infection
#			switch:engine/voting_time/update_votes [ as @a[tag=switch.temp] & at @s ]
#			switch:player/trigger/coupdetat/player_vote
#

playsound item.bundle.insert ambient @s ~ ~ ~ 1 1.2
playsound block.note_block.bell ambient @s ~ ~ ~ 0.4 0.8909

