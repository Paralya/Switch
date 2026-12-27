
#> switch:welcome/journey/world/0
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/0_3
#

kill @e[type=item_display,tag=switch.welcome.camera,distance=..2]
execute in minecraft:overworld positioned 10026.0 134.0 2094.0 unless entity @e[tag=switch.welcome.camera,distance=..0.1] run summon item_display ~ ~ ~ {Tags:["global.ignore.kill","switch.welcome.camera"],Rotation:[-152.0f,0.0f],teleport_duration:2}
execute in minecraft:overworld positioned 10026.0 134.0 2094.0 run tp @s ~ ~ ~ -152.0 0.0
execute positioned 10057 118 2048 run kill @e[tag=switch.welcome.actor,distance=..48]
execute positioned 10057 118 2048 run kill @e[tag=switch.welcome.prop,distance=..48]

