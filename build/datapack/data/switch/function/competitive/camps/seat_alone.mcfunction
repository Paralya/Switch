
#> switch:competitive/camps/seat_alone
#
# @executed	as @a[tag=!detached,sort=random] & at @s
#
# @within	switch:modes/_common/next_role {roles:$(roles)}
#			switch:competitive/camps/seat_player [ as @a[tag=switch.competitive.candidate,sort=random,limit=1] ]
#

scoreboard players remove #seats switch.competitive 1
scoreboard players set @s switch.competitive.camp 1
scoreboard players add @s switch.competitive.small 1

