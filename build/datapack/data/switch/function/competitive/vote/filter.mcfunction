
#> switch:competitive/vote/filter
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/vote/start with storage switch:competitive temp.entries[0]
#			switch:competitive/vote/filter with storage switch:competitive temp.entries[0]
#
# @args		key (unknown)
#			min_players (unknown)
#			max_players (unknown)
#

scoreboard players set #keep switch.data 1
$execute if data storage switch:competitive config.off.$(key) run scoreboard players set #keep switch.data 0
$execute if data storage switch:competitive {last:"$(key)"} run scoreboard players set #keep switch.data 0
$execute unless score #player_count switch.data matches $(min_players)..$(max_players) run scoreboard players set #keep switch.data 0
execute if score #keep switch.data matches 1 run data modify storage switch:competitive temp.pool append from storage switch:competitive temp.entries[0]

data remove storage switch:competitive temp.entries[0]
execute if data storage switch:competitive temp.entries[0] run function switch:competitive/vote/filter with storage switch:competitive temp.entries[0]

