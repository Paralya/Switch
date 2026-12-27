
#> switch:welcome/journey/world/112
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/112_115
#

kill @e[type=item_display,tag=switch.welcome.camera,distance=..2]
execute in minecraft:overworld positioned 2010.0 98.0 -5916.0 unless entity @e[tag=switch.welcome.camera,distance=..0.1] run summon item_display ~ ~ ~ {Tags:["global.ignore.kill","switch.welcome.camera"],Rotation:[242.0f,30.0f],teleport_duration:2}
execute in minecraft:overworld positioned 2010.0 98.0 -5916.0 run tp @s ~ ~ ~ 242.0 30.0
execute positioned 2042 78 -5946 run kill @e[tag=switch.welcome.actor,distance=..48]
execute positioned 2042 78 -5946 run kill @e[tag=switch.welcome.prop,distance=..48]

