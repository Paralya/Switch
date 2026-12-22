
#> switch:competitive/config/count_entry
#
# @within	switch:competitive/config/count with storage switch:competitive temp.entries[0]
#			switch:competitive/config/count_entry with storage switch:competitive temp.entries[0]
#
# @args		key (unknown)
#			min_players (unknown)
#			max_players (unknown)
#

$execute unless data storage switch:competitive config.off.$(key) run scoreboard players add #enabled switch.competitive 1
$execute unless data storage switch:competitive config.off.$(key) if score #present switch.competitive matches $(min_players)..$(max_players) run scoreboard players add #playable switch.competitive 1
data remove storage switch:competitive temp.entries[0]
execute if data storage switch:competitive temp.entries[0] run function switch:competitive/config/count_entry with storage switch:competitive temp.entries[0]

