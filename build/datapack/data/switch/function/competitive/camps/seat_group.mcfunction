
#> switch:competitive/camps/seat_group
#
# @executed	as @a[tag=!detached,sort=random] & at @s
#
# @within	switch:modes/_common/next_role {roles:$(roles)}
#			switch:competitive/camps/deal_small
#			switch:competitive/camps/seat_group
#

execute as @a[tag=!detached,scores={switch.competitive.camp=2}] if score @s switch.competitive.present <= #seats switch.competitive run tag @s add switch.competitive.candidate
execute unless entity @a[tag=switch.competitive.candidate] run return run function switch:competitive/camps/seat_player
function switch:competitive/camps/keep_least_often
execute as @a[tag=switch.competitive.candidate,sort=random,limit=1] run function switch:competitive/camps/seat_ours
tag @a remove switch.competitive.candidate
execute if score #seats switch.competitive matches 1.. run function switch:competitive/camps/seat_group

