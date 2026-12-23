
#> switch:competitive/arrive
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/make_join
#			switch:player/trigger/attach/real_attach
#			switch:competitive/gather [ as @a[tag=!detached] ]
#

execute if entity @s[tag=switch.competitive.viewer] run function switch:competitive/ceremony/leave
execute if score #finale_active switch.data matches 1 run return run function switch:competitive/ceremony/join
function #cinemalya:v1/stop {with:{restore:false}}
clear @s
effect clear @s
gamemode adventure @s
effect give @s saturation infinite 0 true
effect give @s resistance infinite 4 true
execute in switch:game run spawnpoint @s 0 101 -1989
function switch:competitive/to_arrival
execute if score #state switch.competitive matches 1 run function switch:competitive/banners/propose
execute if score #engine_state switch.data matches 2 if score #voting_timer switch.data matches 1.. run function switch:engine/voting_time/message
execute if score #auction switch.competitive matches 1.. run function switch:competitive/auction/join

