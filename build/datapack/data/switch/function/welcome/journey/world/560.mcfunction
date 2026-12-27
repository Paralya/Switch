
#> switch:welcome/journey/world/560
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/560_563
#

kill @e[type=item_display,tag=switch.welcome.camera,distance=..2]
execute in minecraft:overworld positioned 6056.0 131.0 10044.0 unless entity @e[tag=switch.welcome.camera,distance=..0.1] run summon item_display ~ ~ ~ {Tags:["global.ignore.kill","switch.welcome.camera"],Rotation:[-15.0f,32.0f],teleport_duration:2}
execute in minecraft:overworld positioned 6056.0 131.0 10044.0 run tp @s ~ ~ ~ -15.0 32.0
execute positioned 6062 120 10062 run kill @e[tag=switch.welcome.actor,distance=..48]
execute positioned 6062 120 10062 run kill @e[tag=switch.welcome.prop,distance=..48]

