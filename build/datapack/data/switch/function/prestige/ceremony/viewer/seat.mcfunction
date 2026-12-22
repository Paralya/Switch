
#> switch:prestige/ceremony/viewer/seat
#
# @executed	as @a[tag=switch.prestige.viewer] & at @s
#
# @within	switch:prestige/ceremony/step_0 [ as @a[tag=switch.prestige.viewer] & at @s ]
#

posteffect remove @s switch:prestige/pull
function #cinemalya:v1/stop {with:{restore:true}}
function switch:player/jump_timer/on_cinematic
ride @s dismount

execute store result storage switch:prestige seat.id int 1 run scoreboard players get @s switch.id
data modify storage switch:prestige seat.dimension set from entity @s Dimension
data modify storage switch:prestige seat.gamemode set from entity @s playerGameType
data modify storage switch:prestige seat.x set from entity @s Pos[0]
data modify storage switch:prestige seat.y set from entity @s Pos[1]
data modify storage switch:prestige seat.z set from entity @s Pos[2]
data modify storage switch:prestige seat.yaw set from entity @s Rotation[0]
data modify storage switch:prestige seat.pitch set from entity @s Rotation[1]
function switch:prestige/ceremony/viewer/keep_seat with storage switch:prestige seat

tag @s add switch.prestige.seated
attribute @s waypoint_receive_range base set 0
gamemode spectator @s
execute in minecraft:overworld run tp @s 2.68 81.25 -6.88 16.44 50.26

