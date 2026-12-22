
#> switch:competitive/points/rule/shooters
#
# @within	switch:competitive/points/run_rule
#

execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,team=switch.temp.gays] run scoreboard players set @a[tag=switch.competitive.player,team=switch.temp.gays] switch.competitive.earned 8
execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,team=switch.temp.shooters] run scoreboard players set @a[tag=switch.competitive.player,team=switch.temp.shooters] switch.competitive.earned 10

