
#> switch:competitive/squads/turns/reach_player
#
# @executed	as @a[tag=switch.watcher]
#
# @within	switch:modes/race/turn/begin [ as @a[tag=switch.watcher] ]
#

scoreboard players operation #group switch.competitive = @s switch.competitive.group
tp @s @a[tag=!detached,tag=!switch.watcher,predicate=switch:competitive/same_group,limit=1]

