
#> switch:competitive/squads/keep_captains
#
# @within	switch:competitive/points/rank
#

scoreboard players set @a[tag=switch.competitive.unranked,tag=switch.watcher] switch.competitive.key -2000000000
execute as @a[tag=switch.competitive.unranked] run function switch:competitive/squads/lead_group
execute store result score #players switch.competitive if entity @a[tag=switch.competitive.unranked]

