
#> switch:competitive/camps/find_emptiest
#
# @executed	as @a[tag=!detached,sort=random] & at @s
#
# @within	switch:modes/_common/next_role {roles:$(roles)}
#			switch:competitive/camps/place_group
#			switch:competitive/camps/place_player
#

scoreboard players set #free switch.competitive -1
scoreboard players operation #free switch.competitive > #free_1 switch.competitive
scoreboard players operation #free switch.competitive > #free_2 switch.competitive
scoreboard players operation #free switch.competitive > #free_3 switch.competitive
scoreboard players operation #free switch.competitive > #free_4 switch.competitive
scoreboard players set #camp switch.competitive 0
execute if score #camp switch.competitive matches 0 if score #free_1 switch.competitive = #free switch.competitive run scoreboard players set #camp switch.competitive 1
execute if score #camp switch.competitive matches 0 if score #free_2 switch.competitive = #free switch.competitive run scoreboard players set #camp switch.competitive 2
execute if score #camp switch.competitive matches 0 if score #free_3 switch.competitive = #free switch.competitive run scoreboard players set #camp switch.competitive 3
execute if score #camp switch.competitive matches 0 if score #free_4 switch.competitive = #free switch.competitive run scoreboard players set #camp switch.competitive 4

