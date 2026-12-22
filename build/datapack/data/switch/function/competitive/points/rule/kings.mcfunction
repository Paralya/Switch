
#> switch:competitive/points/rule/kings
#
# @within	switch:competitive/points/run_rule
#

execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,team=switch.temp.civil] run scoreboard players set @a[tag=switch.competitive.player,team=switch.temp.civil] switch.competitive.earned 8
execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,team=switch.temp.king] run scoreboard players set @a[tag=switch.competitive.player,team=switch.temp.king] switch.competitive.earned 10

