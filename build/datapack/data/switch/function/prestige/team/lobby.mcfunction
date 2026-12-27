
#> switch:prestige/team/lobby
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/tick_detach
#			switch:prestige/apply
#

execute unless score @s switch.prestige matches 1.. run return run team join switch.z_lobby @s[team=!switch.z_lobby]
execute if score @s switch.prestige matches 1 run team join switch.z_lobby.prestige.1 @s[team=!switch.z_lobby.prestige.1]
execute if score @s switch.prestige matches 2 run team join switch.z_lobby.prestige.2 @s[team=!switch.z_lobby.prestige.2]
execute if score @s switch.prestige matches 3 run team join switch.z_lobby.prestige.3 @s[team=!switch.z_lobby.prestige.3]
execute if score @s switch.prestige matches 4 run team join switch.z_lobby.prestige.4 @s[team=!switch.z_lobby.prestige.4]
execute if score @s switch.prestige matches 5 run team join switch.z_lobby.prestige.5 @s[team=!switch.z_lobby.prestige.5]
execute if score @s switch.prestige matches 6 run team join switch.z_lobby.prestige.6 @s[team=!switch.z_lobby.prestige.6]
execute if score @s switch.prestige matches 7 run team join switch.z_lobby.prestige.7 @s[team=!switch.z_lobby.prestige.7]
execute if score @s switch.prestige matches 8 run team join switch.z_lobby.prestige.8 @s[team=!switch.z_lobby.prestige.8]
execute if score @s switch.prestige matches 9 run team join switch.z_lobby.prestige.9 @s[team=!switch.z_lobby.prestige.9]
execute if score @s switch.prestige matches 10 run team join switch.z_lobby.prestige.10 @s[team=!switch.z_lobby.prestige.10]

