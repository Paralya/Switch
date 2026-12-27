
#> switch:welcome/journey/moment/1688
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/moment/1688_1699
#

kill @e[type=item_display,tag=switch.welcome.camera,distance=..2]
execute in minecraft:overworld positioned -14.0 104.0 -38.0 unless entity @e[tag=switch.welcome.camera,distance=..0.1] run summon item_display ~ ~ ~ {Tags:["global.ignore.kill","switch.welcome.camera"],Rotation:[-20.0f,24.0f],teleport_duration:2}
execute in minecraft:overworld positioned -14.0 104.0 -38.0 run tp @s ~ ~ ~ -20.0 24.0

