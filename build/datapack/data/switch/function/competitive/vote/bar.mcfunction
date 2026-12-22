
#> switch:competitive/vote/bar
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/vote/tick [ as @a[tag=!detached] ]
#

execute unless score @s switch.trigger.game_vote matches ..-1 run return run function switch:competitive/vote/bar_none
scoreboard players set #index switch.competitive -1
scoreboard players operation #index switch.competitive -= @s switch.trigger.game_vote
execute store result storage switch:competitive temp.index int 1 run scoreboard players get #index switch.competitive
function switch:competitive/vote/bar_chosen with storage switch:competitive temp

