
#> switch:modes/gay_shooter/death
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:modes/gay_shooter/joined
#			switch:modes/gay_shooter/process_end [ as @a[tag=!detached] ]
#			string in switch:modes/gay_shooter/tick
#

execute unless score #process_end switch.data matches 1.. run tp @s 10057 119 -9956
gamemode spectator @s[team=!switch.temp.gays]
scoreboard players set @s[team=!switch.temp.gays] switch.alive 0
effect clear @s
clear @s

effect give @s[team=switch.temp.gays] saturation infinite 255 true

