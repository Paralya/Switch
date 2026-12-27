
#> switch:welcome/journey/world/336
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/336_339
#

kill @e[type=item_display,tag=switch.welcome.camera,distance=..2]
execute in minecraft:overworld positioned 2055.0 131.0 2083.0 unless entity @e[tag=switch.welcome.camera,distance=..0.1] run summon item_display ~ ~ ~ {Tags:["global.ignore.kill","switch.welcome.camera"],Rotation:[-103.0f,16.0f],teleport_duration:2}
execute in minecraft:overworld positioned 2055.0 131.0 2083.0 run tp @s ~ ~ ~ -103.0 16.0
execute positioned 2076 123 2080 run kill @e[tag=switch.welcome.actor,distance=..48]
execute positioned 2076 123 2080 run kill @e[tag=switch.welcome.prop,distance=..48]

