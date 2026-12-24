
#> switch:competitive/camps/count_present
#
# @executed	as @a[tag=!detached,sort=random] & at @s
#
# @within	switch:modes/_common/next_role {roles:$(roles)}
#			switch:competitive/camps/begin [ as @a[tag=!detached] ]
#

scoreboard players operation #group switch.competitive = @s switch.competitive.group
execute store result score @s switch.competitive.present if entity @a[tag=!detached,predicate=switch:competitive/same_group]

