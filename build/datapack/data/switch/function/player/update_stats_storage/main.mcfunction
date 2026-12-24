
#> switch:player/update_stats_storage/main
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:stats/util_update_player
#			switch:engine/restart [ as @a ]
#			switch:player/joined
#

# Get username
function switch:utils/read_profile
data modify storage switch:main input set value {player:""}
data modify storage switch:main input.player set from storage switch:temp profile.name

# Insert global stats
function switch:player/update_stats_storage/global_stats with storage switch:main input

# Insert stats per game
data modify storage switch:main copy set from storage switch:main minigames
execute store result score #total_games_not_won switch.data if data storage switch:main minigames[]
execute if data storage switch:main copy[0] run data modify storage switch:main copy[0].player set from storage switch:main input.player
execute if data storage switch:main copy[0] run function switch:player/update_stats_storage/stats_per_minigame with storage switch:main copy[0]

# Advancement "Multigamer"
execute unless score #test_mode switch.data matches 1 if score #total_games_not_won switch.data matches 0 run advancement grant @s only switch:visible/60

