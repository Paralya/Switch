
#> switch:welcome/journey/world/224
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/224_227
#

kill @e[type=item_display,tag=switch.welcome.camera,distance=..2]
execute in minecraft:overworld positioned 10066.0 153.0 -10000.0 unless entity @e[tag=switch.welcome.camera,distance=..0.1] run summon item_display ~ ~ ~ {Tags:["global.ignore.kill","switch.welcome.camera"],Rotation:[45.0f,20.0f],teleport_duration:2}
execute in minecraft:overworld positioned 10066.0 153.0 -10000.0 run tp @s ~ ~ ~ 45.0 20.0
execute positioned 10036 130 -9966 run kill @e[tag=switch.welcome.actor,distance=..48]
execute positioned 10036 130 -9966 run kill @e[tag=switch.welcome.prop,distance=..48]

