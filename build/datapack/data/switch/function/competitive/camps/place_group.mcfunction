
#> switch:competitive/camps/place_group
#
# @executed	as @a[tag=!detached,sort=random] & at @s
#
# @within	switch:modes/_common/next_role {roles:$(roles)}
#			switch:competitive/camps/deal_equal [ as @a[tag=!detached,sort=random,scores={switch.competitive.present=6}] ]
#			switch:competitive/camps/deal_equal [ as @a[tag=!detached,sort=random,scores={switch.competitive.present=5}] ]
#			switch:competitive/camps/deal_equal [ as @a[tag=!detached,sort=random,scores={switch.competitive.present=4}] ]
#			switch:competitive/camps/deal_equal [ as @a[tag=!detached,sort=random,scores={switch.competitive.present=3}] ]
#			switch:competitive/camps/deal_equal [ as @a[tag=!detached,sort=random,scores={switch.competitive.present=2}] ]
#			switch:competitive/camps/deal_equal [ as @a[tag=!detached,sort=random,scores={switch.competitive.present=1}] ]
#

execute if score @s switch.competitive.camp matches 0.. run return 0
function switch:competitive/camps/find_emptiest
scoreboard players operation #group switch.competitive = @s switch.competitive.group
execute if score @s switch.competitive.present > #free switch.competitive run return run scoreboard players set @a[tag=!detached,predicate=switch:competitive/same_group] switch.competitive.camp 0
scoreboard players operation @a[tag=!detached,predicate=switch:competitive/same_group] switch.competitive.camp = #camp switch.competitive
execute if score #camp switch.competitive matches 1 run scoreboard players operation #free_1 switch.competitive -= @s switch.competitive.present
execute if score #camp switch.competitive matches 2 run scoreboard players operation #free_2 switch.competitive -= @s switch.competitive.present
execute if score #camp switch.competitive matches 3 run scoreboard players operation #free_3 switch.competitive -= @s switch.competitive.present
execute if score #camp switch.competitive matches 4 run scoreboard players operation #free_4 switch.competitive -= @s switch.competitive.present

