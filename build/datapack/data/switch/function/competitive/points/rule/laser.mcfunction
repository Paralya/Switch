
#> switch:competitive/points/rule/laser
#
# @within	switch:competitive/points/run_rule
#

execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,scores={switch.alive=10}] run scoreboard players set @a[tag=switch.competitive.player,scores={switch.alive=10}] switch.competitive.earned 8
execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,scores={switch.alive=11}] run scoreboard players set @a[tag=switch.competitive.player,scores={switch.alive=11}] switch.competitive.earned 8

