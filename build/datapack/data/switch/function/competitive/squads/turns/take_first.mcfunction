
#> switch:competitive/squads/turns/take_first
#
# @executed	as @a[tag=!detached,sort=random]
#
# @within	switch:competitive/squads/turns/begin [ as @a[tag=!detached,sort=random] ]
#

scoreboard players operation #group switch.competitive = @s switch.competitive.group
execute if entity @a[tag=!detached,tag=!switch.watcher,predicate=switch:competitive/same_group] run return 0
tag @s remove switch.watcher
scoreboard players set @s switch.competitive.turns 1

