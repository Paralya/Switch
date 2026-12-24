
#> switch:competitive/points/rank
#
# @within	switch:competitive/points/rule/survival
#			switch:competitive/points/rule/points
#			switch:competitive/points/rule/kills
#			switch:competitive/points/rule/strokes
#			switch:competitive/points/rule/race
#

tag @a[tag=switch.competitive.player] add switch.competitive.unranked
execute if score #squads switch.competitive matches 1 run function switch:competitive/squads/keep_captains
scoreboard players set #rank switch.competitive 1
execute if entity @a[tag=switch.competitive.unranked] run function switch:competitive/points/rank_next
execute if score #squads switch.competitive matches 1 run function switch:competitive/squads/share_places

