
#> switch:competitive/points/rule/escape
#
# @within	switch:competitive/points/run_rule
#

scoreboard players set @a[tag=switch.competitive.player] switch.competitive.earned 1
scoreboard players set @a[tag=switch.competitive.player,tag=switch.end_winner] switch.competitive.earned 5

