
#> switch:competitive/squads/count_group
#
# @executed	as @a[tag=switch.competitive.uncounted]
#
# @within	switch:competitive/squads/count_alive [ as @a[tag=switch.competitive.uncounted] ]
#

execute unless entity @s[tag=switch.competitive.uncounted] run return 0
scoreboard players add #remaining_players switch.data 1
scoreboard players operation #group switch.competitive = @s switch.competitive.group
tag @a[tag=switch.competitive.uncounted,predicate=switch:competitive/same_group] remove switch.competitive.uncounted

