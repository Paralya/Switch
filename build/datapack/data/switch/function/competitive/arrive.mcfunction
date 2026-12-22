
#> switch:competitive/arrive
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/make_join
#			switch:player/trigger/attach/real_attach
#			switch:competitive/open [ as @a[tag=!detached] ]
#			switch:competitive/engine_start [ as @a[tag=!detached] ]
#			switch:competitive/intermission [ as @a[tag=!detached] ]
#			switch:competitive/results [ as @a[tag=!detached] ]
#

execute if entity @s[tag=switch.competitive.viewer] run function switch:competitive/ceremony/leave
execute if score #finale_active switch.data matches 1 run return run function switch:competitive/ceremony/join
function #cinemalya:v1/stop {with:{restore:false}}
clear @s
effect clear @s
gamemode adventure @s
effect give @s saturation infinite 0 true
effect give @s resistance infinite 4 true
execute in switch:competitive run spawnpoint @s 0 101 11
function switch:competitive/to_arrival
execute if score #state switch.competitive matches 1 run function switch:competitive/banners/propose
execute if score #engine_state switch.data matches 2 if score #voting_timer switch.data matches 1.. run function switch:engine/voting_time/message

