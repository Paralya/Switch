
#> switch:community/release_pending
#
# @executed	in minecraft:overworld
#
# @within	switch:community/announce_in_lobby
#			switch:community/game_started
#

data modify storage switch:community ready append from storage switch:community pending[]
data modify storage switch:community pending set value []

