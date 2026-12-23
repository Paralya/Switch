
#> switch:competitive/name
#
# @executed	as @a[tag=switch.competitive.moved] & at @s
#
# @within	switch:competitive/group/join
#			switch:competitive/group/name_undecided
#			switch:competitive/dialog/players/add_newcomer
#			switch:competitive/request/ask
#			switch:competitive/objects/read_player
#			switch:competitive/history/note
#

# As a player: storage temp.name
execute in minecraft:overworld run setblock 0 13 0 air
execute in minecraft:overworld run setblock 0 13 0 yellow_shulker_box
execute in minecraft:overworld run loot insert 0 13 0 loot switch:get_username
execute in minecraft:overworld run data modify storage switch:competitive temp.name set from block 0 13 0 Items[0].components."minecraft:profile".name
execute in minecraft:overworld run setblock 0 13 0 air

