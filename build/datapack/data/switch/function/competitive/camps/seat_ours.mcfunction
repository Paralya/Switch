
#> switch:competitive/camps/seat_ours
#
# @executed	as @a[tag=!detached,sort=random] & at @s
#
# @within	switch:modes/_common/next_role {roles:$(roles)}
#			switch:competitive/camps/seat_group [ as @a[tag=switch.competitive.candidate,sort=random,limit=1] ]
#

scoreboard players operation #group switch.competitive = @s switch.competitive.group
scoreboard players operation #seats switch.competitive -= @s switch.competitive.present
scoreboard players set @a[tag=!detached,predicate=switch:competitive/same_group] switch.competitive.camp 1
scoreboard players add @a[tag=!detached,predicate=switch:competitive/same_group] switch.competitive.small 1

