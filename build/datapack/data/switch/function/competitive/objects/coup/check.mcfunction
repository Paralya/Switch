
#> switch:competitive/objects/coup/check
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/coup/list {key:"$(key)",min_players:$(min_players),max_players:$(max_players)}
#			switch:competitive/objects/coup/choose with storage switch:competitive temp.entry
#
# @args		key (string)
#			min_players (unknown)
#			max_players (unknown)
#

# #keep is 1 for a game switched on that #player_count players can play, even the last one played
scoreboard players set #keep switch.data 1
$execute if data storage switch:competitive config.off.$(key) run scoreboard players set #keep switch.data 0
$execute unless score #player_count switch.data matches $(min_players)..$(max_players) run scoreboard players set #keep switch.data 0

