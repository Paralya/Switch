
#> switch:player/trigger/detach/basic_stuff
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/make_join
#			switch:player/trigger/detach/main
#			switch:welcome/choice/start
#			switch:competitive/close [ as @a[tag=...,gamemode=spectator] ]
#

execute in minecraft:overworld run spawnpoint @s 0 70 0
scoreboard players set @s switch.lobby_respawn 0
function switch:player/jump_timer/cancel
function switch:player/practice/disable
function switch:player/layout/deactivate
effect clear @s
function switch:engine/ambiance/remove
execute if entity @s[tag=switch.competitive.viewer] run function switch:competitive/ceremony/leave
function switch:utils/reset_attributes
effect give @s saturation infinite 0 true
effect give @s regeneration 10 255 true
gamemode adventure @s
clear @s
xp set @s 0 levels
xp set @s 0 points

# Kill any cinematic entity that was linked to the player
function #cinemalya:v1/stop {with:{restore:false}}

# Teleport to the lobby (cinematic if close, otherwise tp)
scoreboard players set #is_close switch.data 0
execute at @s if dimension minecraft:overworld positioned 0 69.69 0 store success score #is_close switch.data if entity @s[distance=..200]
execute if score #is_close switch.data matches 1 run function #cinemalya:v1/launch {with:{x:0.5,y:69.69,z:0.5,duration:20,pitch:0,yaw:0,arc_height:20.0,particle:"minecraft:glow",smoothing:1}}
execute if score #is_close switch.data matches 0 in minecraft:overworld run tp @s 0 69.69 0 0 0

