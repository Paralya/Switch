
#> switch:competitive/squads/gather_mates
#
# @executed	as @a[tag=switch.competitive.uncounted,sort=random] & at @s
#
# @within	switch:competitive/squads/gather [ as @a[tag=switch.competitive.uncounted,sort=random] & at @s ]
#

execute unless entity @s[tag=switch.competitive.uncounted] run return 0
tag @s remove switch.competitive.uncounted
scoreboard players operation #group switch.competitive = @s switch.competitive.group
execute as @a[tag=switch.competitive.uncounted,predicate=switch:competitive/same_group] run function switch:competitive/squads/stand_beside

