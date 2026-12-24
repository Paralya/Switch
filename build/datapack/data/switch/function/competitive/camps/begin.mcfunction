
#> switch:competitive/camps/begin
#
# @executed	as @a[tag=!detached,sort=random] & at @s
#
# @within	switch:modes/_common/next_role {roles:$(roles)}
#			switch:competitive/camps/deal_equal
#			switch:competitive/camps/deal_small
#

scoreboard players set #dealt switch.competitive 1
scoreboard players reset * switch.competitive.camp
execute as @a[tag=!detached] run function switch:competitive/camps/count_present
execute store result score #present switch.competitive if entity @a[tag=!detached]

