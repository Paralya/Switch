
#> switch:competitive/points/rule/hunters
#
# @within	switch:competitive/points/run_rule
#

execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,team=switch.temp.mouse] run scoreboard players set @a[tag=switch.competitive.player,team=switch.temp.mouse] switch.competitive.earned 8
execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,team=switch.temp.hunter] run scoreboard players set @a[tag=switch.competitive.player,team=switch.temp.hunter] switch.competitive.earned 10

