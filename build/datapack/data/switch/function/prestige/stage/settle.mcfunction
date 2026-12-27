
#> switch:prestige/stage/settle
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5 & positioned ~ ~20 ~
#
# @within	switch:prestige/ceremony/step_73 with storage switch:prestige formation [ in minecraft:overworld & positioned 0.5 69 0.5 & positioned ~ ~20 ~ ]
#
# @args		badge (unknown)
#

$execute as @e[type=item_display,tag=switch.prestige.badge,distance=..48] run data merge entity @s {start_interpolation:-1,interpolation_duration:12,transformation:{scale:[$(badge)f,$(badge)f,$(badge)f],translation:[0f,0f,0f]}}

