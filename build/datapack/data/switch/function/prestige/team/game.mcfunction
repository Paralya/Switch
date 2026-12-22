
#> switch:prestige/team/game
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/trigger/attach/real_attach
#			switch:prestige/team/leave_mode [ as @a[tag=!detached,scores={switch.prestige=1..}] ]
#			switch:prestige/apply
#

execute if score @s switch.prestige matches 1 run team join switch.prestige.1 @s
execute if score @s switch.prestige matches 2 run team join switch.prestige.2 @s
execute if score @s switch.prestige matches 3 run team join switch.prestige.3 @s
execute if score @s switch.prestige matches 4 run team join switch.prestige.4 @s
execute if score @s switch.prestige matches 5 run team join switch.prestige.5 @s
execute if score @s switch.prestige matches 6 run team join switch.prestige.6 @s
execute if score @s switch.prestige matches 7 run team join switch.prestige.7 @s
execute if score @s switch.prestige matches 8 run team join switch.prestige.8 @s
execute if score @s switch.prestige matches 9 run team join switch.prestige.9 @s
execute if score @s switch.prestige matches 10 run team join switch.prestige.10 @s

