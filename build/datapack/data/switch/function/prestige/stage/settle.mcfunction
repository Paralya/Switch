
#> switch:prestige/stage/settle
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5 & positioned ~ ~20 ~
#
# @within	switch:prestige/ceremony/step_506 [ in minecraft:overworld & positioned 0.5 69 0.5 & positioned ~ ~20 ~ ]
#

execute as @e[type=item_display,tag=switch.prestige.badge,distance=..48] run data merge entity @s {start_interpolation:-1,interpolation_duration:12,transformation:{scale:[7.4f,7.4f,7.4f],translation:[0f,0f,0f]}}

