
#> switch:welcome/choice/start
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/enter
#

scoreboard players operation @s switch.reconnect = #score switch.reconnect
scoreboard players set @s switch.welcome -600
scoreboard players set @s switch.welcome.language 0
scoreboard players set @s switch.welcome.side 0
scoreboard players reset @s switch.welcome.look

execute in minecraft:overworld run tp @s 0 320 0
function switch:player/trigger/detach/basic_stuff
function switch:welcome/remove_effects
posteffect add @s switch:welcome/journey
posteffect add @s switch:welcome/bands
posteffect add @s switch:welcome/wake
posteffect add @s switch:welcome/closed

effect give @s invisibility infinite 0 true
attribute @s movement_speed base set 0
attribute @s jump_strength base set 0
attribute @s waypoint_receive_range base set 0
execute in minecraft:overworld run function switch:welcome/choice/sit

