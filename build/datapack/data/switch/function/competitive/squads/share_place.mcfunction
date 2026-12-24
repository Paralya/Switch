
#> switch:competitive/squads/share_place
#
# @executed	as @a[tag=switch.competitive.captain]
#
# @within	switch:competitive/squads/share_places [ as @a[tag=switch.competitive.captain] ]
#

scoreboard players operation #group switch.competitive = @s switch.competitive.group
scoreboard players operation @a[tag=switch.competitive.player,predicate=switch:competitive/same_group] switch.competitive.rank = @s switch.competitive.rank
scoreboard players operation @a[tag=switch.competitive.player,predicate=switch:competitive/same_group] switch.competitive.earned = @s switch.competitive.earned

