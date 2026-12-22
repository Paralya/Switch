
#> switch:player/jump_timer/on_cinematic
#
# @executed	as @a[tag=switch.prestige.viewer] & at @s
#
# @within	#cinemalya:v1/signals/on_launch
#			switch:prestige/ceremony/viewer/seat
#

execute if entity @s[tag=switch.jump_timing] run function switch:player/jump_timer/cancel

