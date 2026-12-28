
#> switch:competitive/points/rule/teams
#
# @within	switch:competitive/points/run_rule
#

execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,team=switch.temp.red] run scoreboard players set @a[tag=switch.competitive.player,team=switch.temp.red] switch.competitive.earned 8
execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,team=switch.temp.red] run scoreboard players set @a[tag=switch.competitive.player,team=switch.temp.red_king] switch.competitive.earned 8
execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,team=switch.temp.red_king] run scoreboard players set @a[tag=switch.competitive.player,team=switch.temp.red] switch.competitive.earned 8
execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,team=switch.temp.red_king] run scoreboard players set @a[tag=switch.competitive.player,team=switch.temp.red_king] switch.competitive.earned 8
execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,team=switch.temp.blue] run scoreboard players set @a[tag=switch.competitive.player,team=switch.temp.blue] switch.competitive.earned 8
execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,team=switch.temp.blue] run scoreboard players set @a[tag=switch.competitive.player,team=switch.temp.blue_king] switch.competitive.earned 8
execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,team=switch.temp.blue_king] run scoreboard players set @a[tag=switch.competitive.player,team=switch.temp.blue] switch.competitive.earned 8
execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,team=switch.temp.blue_king] run scoreboard players set @a[tag=switch.competitive.player,team=switch.temp.blue_king] switch.competitive.earned 8
execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,team=switch.temp.green] run scoreboard players set @a[tag=switch.competitive.player,team=switch.temp.green] switch.competitive.earned 8
execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,team=switch.temp.green] run scoreboard players set @a[tag=switch.competitive.player,team=switch.temp.green_king] switch.competitive.earned 8
execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,team=switch.temp.green_king] run scoreboard players set @a[tag=switch.competitive.player,team=switch.temp.green] switch.competitive.earned 8
execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,team=switch.temp.green_king] run scoreboard players set @a[tag=switch.competitive.player,team=switch.temp.green_king] switch.competitive.earned 8
execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,team=switch.temp.yellow] run scoreboard players set @a[tag=switch.competitive.player,team=switch.temp.yellow] switch.competitive.earned 8
execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,team=switch.temp.yellow] run scoreboard players set @a[tag=switch.competitive.player,team=switch.temp.yellow_king] switch.competitive.earned 8
execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,team=switch.temp.yellow_king] run scoreboard players set @a[tag=switch.competitive.player,team=switch.temp.yellow] switch.competitive.earned 8
execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,team=switch.temp.yellow_king] run scoreboard players set @a[tag=switch.competitive.player,team=switch.temp.yellow_king] switch.competitive.earned 8
execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,team=switch.rush_the_point.red] run scoreboard players set @a[tag=switch.competitive.player,team=switch.rush_the_point.red] switch.competitive.earned 8
execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,team=switch.rush_the_point.blue] run scoreboard players set @a[tag=switch.competitive.player,team=switch.rush_the_point.blue] switch.competitive.earned 8
execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,team=switch.glassrunner.red] run scoreboard players set @a[tag=switch.competitive.player,team=switch.glassrunner.red] switch.competitive.earned 8
execute if entity @a[tag=switch.competitive.player,tag=switch.end_winner,team=switch.glassrunner.blue] run scoreboard players set @a[tag=switch.competitive.player,team=switch.glassrunner.blue] switch.competitive.earned 8

