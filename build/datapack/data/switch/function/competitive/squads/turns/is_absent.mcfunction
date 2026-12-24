
#> switch:competitive/squads/turns/is_absent
#
# @executed	as @a[tag=!...,scores={switch.alive=1}]
#
# @within	switch:modes/minigolf/turn/tick [ as @a[tag=!...,scores={switch.alive=1}] ]
#			switch:modes/race/turn/tick [ as @a[tag=!...,scores={switch.alive=1}] ]
#

execute if predicate switch:presses_a_key run scoreboard players set @s switch.competitive.idle 0
scoreboard players add @s switch.competitive.idle 1
scoreboard players operation #idle_part switch.competitive = @s switch.competitive.idle
scoreboard players operation #idle_part switch.competitive %= #20 switch.data
execute unless score #idle_part switch.competitive matches 0 run return fail

execute store result score #view switch.competitive run data get entity @s Rotation[0] 100
execute store result score #pitch switch.competitive run data get entity @s Rotation[1] 100
scoreboard players operation #view switch.competitive += #pitch switch.competitive
execute unless score #view switch.competitive = @s switch.competitive.view run scoreboard players set @s switch.competitive.idle 0
scoreboard players operation @s switch.competitive.view = #view switch.competitive

execute if score @s switch.competitive.idle matches 200.. run return 1
return fail

