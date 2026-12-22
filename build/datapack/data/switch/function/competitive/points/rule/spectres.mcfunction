
#> switch:competitive/points/rule/spectres
#
# @within	switch:competitive/points/run_rule
#

execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,team=switch.temp.visible] run scoreboard players set @a[tag=switch.competitive.player,team=switch.temp.visible] switch.competitive.earned 8
execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,team=switch.temp.spectre] run scoreboard players set @a[tag=switch.competitive.player,team=switch.temp.spectre] switch.competitive.earned 10

