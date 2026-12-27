
#> switch:modes/bombardement/death
#
# @executed	as @a[tag=!detached,gamemode=!spectator,predicate=switch:touches_water] & at @s
#
# @within	switch:modes/bombardement/tick [ as @a[tag=!detached,gamemode=!spectator,predicate=switch:touches_water] & at @s ]
#			string in switch:modes/bombardement/tick
#			switch:modes/bombardement/joined
#			switch:modes/bombardement/explode [ as @a[tag=!detached,gamemode=!spectator,distance=..1.5] & at @s ]
#			switch:modes/bombardement/ball_tick [ as @a[tag=!detached,gamemode=!spectator,distance=..1.5] & at @s ]
#			switch:modes/bombardement/process_end [ as @a[tag=!detached] ]
#

execute unless score #test_mode switch.data matches 1 if entity @s[gamemode=!spectator,predicate=!switch:touches_water] if score #bombardement_seconds switch.data matches 0..5 run advancement grant @s only switch:visible/79
function switch:modes/bombardement/translations/death
execute if entity @s[gamemode=!spectator] run function switch:modes/bombardement/record_runner_up
function switch:modes/_common/death_spectator

