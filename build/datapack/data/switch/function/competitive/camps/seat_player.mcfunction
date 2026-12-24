
#> switch:competitive/camps/seat_player
#
# @executed	as @a[tag=!detached,sort=random] & at @s
#
# @within	switch:modes/_common/next_role {roles:$(roles)}
#			switch:competitive/camps/seat_group
#			switch:competitive/camps/seat_player
#

tag @a[tag=!detached,scores={switch.competitive.camp=2}] add switch.competitive.candidate
execute unless entity @a[tag=switch.competitive.candidate] run return 0
function switch:competitive/camps/keep_least_often
execute as @a[tag=switch.competitive.candidate,sort=random,limit=1] run function switch:competitive/camps/seat_alone
tag @a remove switch.competitive.candidate
execute if score #seats switch.competitive matches 1.. run function switch:competitive/camps/seat_player

