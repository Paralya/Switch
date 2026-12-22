
#> switch:competitive/points/rule/points
#
# @within	switch:competitive/points/run_rule
#

execute as @a[tag=switch.competitive.player] run scoreboard players operation @s switch.competitive.key = @s switch.temp.points
function switch:competitive/points/rank

