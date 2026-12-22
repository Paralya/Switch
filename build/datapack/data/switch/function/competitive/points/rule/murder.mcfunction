
#> switch:competitive/points/rule/murder
#
# @within	switch:competitive/points/run_rule
#

execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,scores={switch.temp.role=1..2}] run scoreboard players set @a[tag=switch.competitive.player,scores={switch.temp.role=1..2}] switch.competitive.earned 8
execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,scores={switch.temp.role=3}] run scoreboard players set @a[tag=switch.competitive.player,scores={switch.temp.role=3}] switch.competitive.earned 10

