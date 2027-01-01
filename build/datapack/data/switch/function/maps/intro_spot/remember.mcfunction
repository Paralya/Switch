
#> switch:maps/intro_spot/remember
#
# @executed	as @a[tag=!detached]
#
# @within	switch:modes/call_of_duty/placed [ as @a[tag=!detached] ]
#			switch:maps/intro_spread [ as @a[tag=!detached] ]
#

execute store result storage switch:temp intro_spot.id int 1 run scoreboard players get @s switch.id
data modify storage switch:temp intro_spot.gamemode set from entity @s playerGameType
data modify storage switch:temp intro_spot.dimension set from entity @s Dimension
data modify storage switch:temp intro_spot.x set from entity @s Pos[0]
data modify storage switch:temp intro_spot.y set from entity @s Pos[1]
data modify storage switch:temp intro_spot.z set from entity @s Pos[2]
data modify storage switch:temp intro_spot.yaw set from entity @s Rotation[0]
data modify storage switch:temp intro_spot.pitch set from entity @s Rotation[1]
function switch:maps/intro_spot/keep with storage switch:temp intro_spot

