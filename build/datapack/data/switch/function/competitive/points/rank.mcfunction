
#> switch:competitive/points/rank
#
# @within	switch:competitive/points/rule/survival
#			switch:competitive/points/rule/points
#			switch:competitive/points/rule/kills
#			switch:competitive/points/rule/strokes
#			switch:competitive/points/rule/race
#

tag @a[tag=switch.competitive.player] add switch.competitive.unranked
scoreboard players set #rank switch.competitive 1
execute if entity @a[tag=switch.competitive.unranked] run function switch:competitive/points/rank_next

