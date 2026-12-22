
#> switch:competitive/points/rule/survival
#
# @within	switch:competitive/points/run_rule
#

execute as @a[tag=switch.competitive.player] run scoreboard players operation @s switch.competitive.key = @s switch.competitive.out
scoreboard players set @a[tag=switch.competitive.player,scores={switch.competitive.out=0}] switch.competitive.key 1000000000
scoreboard players set @a[tag=switch.competitive.player,tag=switch.end_winner] switch.competitive.key 2000000000
function switch:competitive/points/rank

