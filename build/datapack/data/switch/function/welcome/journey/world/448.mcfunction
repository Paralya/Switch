
#> switch:welcome/journey/world/448
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/448_451
#

kill @e[type=item_display,tag=switch.welcome.camera,distance=..2]
execute in minecraft:overworld positioned 10010.0 157.0 -11951.5 unless entity @e[tag=switch.welcome.camera,distance=..0.1] run summon item_display ~ ~ ~ {Tags:["global.ignore.kill","switch.welcome.camera"],Rotation:[-90.0f,17.0f],teleport_duration:2}
execute in minecraft:overworld positioned 10010.0 157.0 -11951.5 run tp @s ~ ~ ~ -90.0 17.0
execute positioned 10050 126 -11950 run kill @e[tag=switch.welcome.actor,distance=..48]
execute positioned 10050 126 -11950 run kill @e[tag=switch.welcome.prop,distance=..48]

