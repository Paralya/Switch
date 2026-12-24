
#> switch:competitive/camps/place_player
#
# @executed	as @a[tag=!detached,sort=random] & at @s
#
# @within	switch:modes/_common/next_role {roles:$(roles)}
#			switch:competitive/camps/deal_equal [ as @a[tag=!detached,sort=random,scores={switch.competitive.camp=0}] ]
#

function switch:competitive/camps/find_emptiest
scoreboard players operation @s switch.competitive.camp = #camp switch.competitive
execute if score #camp switch.competitive matches 1 run scoreboard players remove #free_1 switch.competitive 1
execute if score #camp switch.competitive matches 2 run scoreboard players remove #free_2 switch.competitive 1
execute if score #camp switch.competitive matches 3 run scoreboard players remove #free_3 switch.competitive 1
execute if score #camp switch.competitive matches 4 run scoreboard players remove #free_4 switch.competitive 1

