
#> switch:competitive/points/rule/race
#
# @within	switch:competitive/points/run_rule
#

execute as @a[tag=switch.competitive.player] run scoreboard players operation @s switch.competitive.key -= @s switch.temp.pv_classement
function switch:competitive/points/rank

