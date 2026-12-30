
#> switch:modes/moutron/death
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:modes/moutron/joined
#			switch:modes/moutron/kill_kart
#			switch:modes/moutron/process_end [ as @a[tag=!detached] ]
#			string in switch:modes/moutron/tick
#

function switch:modes/moutron/translations/death
execute if entity @s[gamemode=!spectator] at @s as @p[tag=switch.moutron_killer] run function switch:modes/moutron/adv_kill
execute if entity @s[gamemode=!spectator] run scoreboard players add @s switch.stats.deaths 1

ride @s dismount
execute unless score #process_end switch.data matches 1.. if entity @s[gamemode=spectator] at @n[type=marker,tag=switch.selected_map] run tp @s ~ ~ ~ ~ ~
gamemode spectator @s
effect clear @s
effect give @s night_vision infinite 255 true
clear @s

