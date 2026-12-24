
#> switch:competitive/camps/deal_equal
#
# @executed	as @a[tag=!detached,sort=random] & at @s
#
# @within	switch:modes/_common/next_role {roles:$(roles)}
#			switch:competitive/camps/equal {camps:$(roles)}
#
# @args		camps (int)
#

function switch:competitive/camps/begin

# #free_<camp>: its seats, the first camps having the players left by an uneven division
$scoreboard players set #camps switch.competitive $(camps)
scoreboard players operation #left_over switch.competitive = #present switch.competitive
scoreboard players operation #left_over switch.competitive %= #camps switch.competitive
scoreboard players operation #present switch.competitive /= #camps switch.competitive
scoreboard players operation #free_1 switch.competitive = #present switch.competitive
scoreboard players operation #free_2 switch.competitive = #present switch.competitive
scoreboard players operation #free_3 switch.competitive = #present switch.competitive
scoreboard players operation #free_4 switch.competitive = #present switch.competitive
execute if score #left_over switch.competitive matches 1.. run scoreboard players add #free_1 switch.competitive 1
execute if score #left_over switch.competitive matches 2.. run scoreboard players add #free_2 switch.competitive 1
execute if score #left_over switch.competitive matches 3.. run scoreboard players add #free_3 switch.competitive 1
execute if score #camps switch.competitive matches ..0 run scoreboard players set #free_1 switch.competitive -1
execute if score #camps switch.competitive matches ..1 run scoreboard players set #free_2 switch.competitive -1
execute if score #camps switch.competitive matches ..2 run scoreboard players set #free_3 switch.competitive -1
execute if score #camps switch.competitive matches ..3 run scoreboard players set #free_4 switch.competitive -1

# A group that no camp can hold whole gets 0, and its members take the seats left one by one
execute as @a[tag=!detached,sort=random,scores={switch.competitive.present=6}] run function switch:competitive/camps/place_group
execute as @a[tag=!detached,sort=random,scores={switch.competitive.present=5}] run function switch:competitive/camps/place_group
execute as @a[tag=!detached,sort=random,scores={switch.competitive.present=4}] run function switch:competitive/camps/place_group
execute as @a[tag=!detached,sort=random,scores={switch.competitive.present=3}] run function switch:competitive/camps/place_group
execute as @a[tag=!detached,sort=random,scores={switch.competitive.present=2}] run function switch:competitive/camps/place_group
execute as @a[tag=!detached,sort=random,scores={switch.competitive.present=1}] run function switch:competitive/camps/place_group
execute as @a[tag=!detached,sort=random,scores={switch.competitive.camp=0}] run function switch:competitive/camps/place_player

