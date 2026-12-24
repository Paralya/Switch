
#> switch:competitive/camps/keep_least_often
#
# @executed	as @a[tag=!detached,sort=random] & at @s
#
# @within	switch:modes/_common/next_role {roles:$(roles)}
#			switch:competitive/camps/seat_group
#			switch:competitive/camps/seat_player
#

scoreboard players set #least switch.competitive 2147483647
scoreboard players operation #least switch.competitive < @a[tag=switch.competitive.candidate] switch.competitive.small
execute as @a[tag=switch.competitive.candidate] unless score @s switch.competitive.small = #least switch.competitive run tag @s remove switch.competitive.candidate

