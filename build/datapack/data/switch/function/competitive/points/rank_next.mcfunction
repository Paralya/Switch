
#> switch:competitive/points/rank_next
#
# @within	switch:competitive/points/rank
#			switch:competitive/points/rank_next
#

# The players tied for the best key left share this place, and the next one starts after all of them
scoreboard players set #best switch.competitive -2147483648
scoreboard players operation #best switch.competitive > @a[tag=switch.competitive.unranked] switch.competitive.key
execute as @a[tag=switch.competitive.unranked] if score @s switch.competitive.key = #best switch.competitive run tag @s add switch.competitive.same
function switch:competitive/points/place
scoreboard players operation @a[tag=switch.competitive.same] switch.competitive.rank = #rank switch.competitive
scoreboard players operation @a[tag=switch.competitive.same] switch.competitive.earned = #place_points switch.competitive

execute store result score #tied switch.competitive if entity @a[tag=switch.competitive.same]
scoreboard players operation #rank switch.competitive += #tied switch.competitive
tag @a[tag=switch.competitive.same] remove switch.competitive.unranked
tag @a remove switch.competitive.same
execute if entity @a[tag=switch.competitive.unranked] run function switch:competitive/points/rank_next

