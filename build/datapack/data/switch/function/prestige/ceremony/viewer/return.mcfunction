
#> switch:prestige/ceremony/viewer/return
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:prestige/ceremony/viewer/leave
#			switch:prestige/ceremony/step_566 [ as @a[tag=switch.prestige.seated] & at @s ]
#			switch:prestige/ceremony/step_578 [ as @a[tag=switch.prestige.seated] & at @s ]
#

execute unless entity @s[tag=switch.prestige.seated] run return fail
tag @s remove switch.prestige.seated
attribute @s waypoint_receive_range base reset
spectate

execute store result storage switch:prestige seat.id int 1 run scoreboard players get @s switch.id
function switch:prestige/ceremony/viewer/take_seat with storage switch:prestige seat
execute if data storage switch:prestige seat{gamemode:0} run gamemode survival @s
execute if data storage switch:prestige seat{gamemode:1} run gamemode creative @s
execute if data storage switch:prestige seat{gamemode:2} run gamemode adventure @s
execute if data storage switch:prestige seat{gamemode:3} run gamemode spectator @s
function switch:prestige/ceremony/viewer/teleport with storage switch:prestige seat
execute if entity @s[tag=switch.jump_timing] run function switch:player/jump_timer/resume

function switch:prestige/ceremony/viewer/remove_effects
posteffect add @s switch:prestige/back

