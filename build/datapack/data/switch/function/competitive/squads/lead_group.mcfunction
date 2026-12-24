
#> switch:competitive/squads/lead_group
#
# @executed	as @a[tag=switch.competitive.unranked]
#
# @within	switch:competitive/squads/keep_captains [ as @a[tag=switch.competitive.unranked] ]
#

execute unless entity @s[tag=switch.competitive.unranked] run return 0
scoreboard players operation #group switch.competitive = @s switch.competitive.group
scoreboard players operation @s switch.competitive.key > @a[tag=switch.competitive.player,predicate=switch:competitive/same_group] switch.competitive.key
tag @a[tag=switch.competitive.player,predicate=switch:competitive/same_group] remove switch.competitive.unranked
tag @s add switch.competitive.unranked
tag @s add switch.competitive.captain

