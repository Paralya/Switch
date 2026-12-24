
#> switch:modes/race/summon_kart
#
# @executed	at @s
#
# @within	switch:modes/race/turn/take_over [ at @s ]
#			switch:modes/race/give_items [ as @a[tag=!...] & at @s ]
#

execute if score @s switch.race.kart matches ..0 run scoreboard players set @s shopping_kart.current_model 0
execute if score @s switch.race.kart matches 1 run scoreboard players set @s shopping_kart.current_model 1
execute if score @s switch.race.kart matches 2 run scoreboard players set @s shopping_kart.current_model 23
execute if score @s switch.race.kart matches 3 run scoreboard players set @s shopping_kart.current_model 42
execute if score @s switch.race.kart matches 4 run scoreboard players set @s shopping_kart.current_model 25
execute if score @s switch.race.kart matches 5 run scoreboard players set @s shopping_kart.current_model 22
execute if score @s switch.race.kart matches 6 run scoreboard players set @s shopping_kart.current_model 24
execute if score @s switch.race.kart matches 7 run scoreboard players set @s shopping_kart.current_model 26
execute if score @s switch.race.kart matches 8 run scoreboard players set @s shopping_kart.current_model 27
execute if score @s switch.race.kart matches 9 run scoreboard players set @s shopping_kart.current_model 28
execute if score @s switch.race.kart matches 10 run scoreboard players set @s shopping_kart.current_model 29
execute if score @s switch.race.kart matches 11 run scoreboard players set @s shopping_kart.current_model 30
execute if score @s switch.race.kart matches 12 run scoreboard players set @s shopping_kart.current_model 31
execute if score @s switch.race.kart matches 13 run scoreboard players set @s shopping_kart.current_model 32
execute if score @s switch.race.kart matches 14 run scoreboard players set @s shopping_kart.current_model 33
execute if score @s switch.race.kart matches 15 run scoreboard players set @s shopping_kart.current_model 34
execute if score @s switch.race.kart matches 16 run scoreboard players set @s shopping_kart.current_model 35
execute if score @s switch.race.kart matches 17 run scoreboard players set @s shopping_kart.current_model 36
execute if score @s switch.race.kart matches 18 run scoreboard players set @s shopping_kart.current_model 37
execute if score @s switch.race.kart matches 19 run scoreboard players set @s shopping_kart.current_model 38
execute if score @s switch.race.kart matches 20 run scoreboard players set @s shopping_kart.current_model 39
execute if score @s switch.race.kart matches 21 run scoreboard players set @s shopping_kart.current_model 40
execute if score @s switch.race.kart matches 22 run scoreboard players set @s shopping_kart.current_model 3
execute if score @s switch.race.kart matches 23 run scoreboard players set @s shopping_kart.current_model 4
execute if score @s switch.race.kart matches 24 run scoreboard players set @s shopping_kart.current_model 5
execute if score @s switch.race.kart matches 25 run scoreboard players set @s shopping_kart.current_model 6
execute if score @s switch.race.kart matches 26 run scoreboard players set @s shopping_kart.current_model 7
execute if score @s switch.race.kart matches 27 run scoreboard players set @s shopping_kart.current_model 8
execute if score @s switch.race.kart matches 28 run scoreboard players set @s shopping_kart.current_model 9
execute if score @s switch.race.kart matches 29 run scoreboard players set @s shopping_kart.current_model 10
execute if score @s switch.race.kart matches 30 run scoreboard players set @s shopping_kart.current_model 11
execute if score @s switch.race.kart matches 31 run scoreboard players set @s shopping_kart.current_model 12
execute if score @s switch.race.kart matches 32 run scoreboard players set @s shopping_kart.current_model 13
execute if score @s switch.race.kart matches 33 run scoreboard players set @s shopping_kart.current_model 18
execute if score @s switch.race.kart matches 34 run scoreboard players set @s shopping_kart.current_model 19
execute if score @s switch.race.kart matches 35 run scoreboard players set @s shopping_kart.current_model 20
execute if score @s switch.race.kart matches 36 run scoreboard players set @s shopping_kart.current_model 21
execute if score @s switch.race.kart matches 37 run scoreboard players set @s shopping_kart.current_model 2
execute if score @s switch.race.kart matches 38 run scoreboard players set @s shopping_kart.current_model 14
execute if score @s switch.race.kart matches 39 run scoreboard players set @s shopping_kart.current_model 15
execute if score @s switch.race.kart matches 40 run scoreboard players set @s shopping_kart.current_model 16
execute if score @s switch.race.kart matches 41 run scoreboard players set @s shopping_kart.current_model 43
execute if score @s switch.race.kart matches 42 run scoreboard players set @s shopping_kart.current_model 44
execute if score @s switch.race.kart matches 43 run scoreboard players set @s shopping_kart.current_model 45
execute if score @s switch.race.kart matches 44 run scoreboard players set @s shopping_kart.current_model 53
execute if score @s switch.race.kart matches 45 run scoreboard players set @s shopping_kart.current_model 41
execute if score @s switch.race.kart matches 46 run scoreboard players set @s shopping_kart.current_model 51
execute if score @s switch.race.kart matches 47 run scoreboard players set @s shopping_kart.current_model 52
execute if score @s switch.race.kart matches 48 run scoreboard players set @s shopping_kart.current_model 54
execute if score @s switch.race.kart matches 49 run scoreboard players set @s shopping_kart.current_model 55
function shopping_kart:kart/switch_model/summon_new_kart

