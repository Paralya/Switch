
#> switch:modes/pillars_of_fortune/carpool
#
# @executed	as @a[tag=!detached,gamemode=survival,predicate=switch:has_vehicle]
#
# @within	switch:modes/pillars_of_fortune/second [ as @a[tag=!detached,gamemode=survival,predicate=switch:has_vehicle] ]
#

scoreboard players set #riders switch.data 0
execute on passengers if entity @s[type=player] run scoreboard players add #riders switch.data 1
execute if score #riders switch.data matches 4.. on passengers if entity @s[type=player] run advancement grant @s only switch:visible/88

