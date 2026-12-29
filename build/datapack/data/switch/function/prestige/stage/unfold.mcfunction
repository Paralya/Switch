
#> switch:prestige/stage/unfold
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5 & positioned ~ ~20 ~
#
# @within	switch:prestige/ceremony/step_491 [ in minecraft:overworld & positioned 0.5 69 0.5 & positioned ~ ~20 ~ ]
#

execute as @e[type=item_display,tag=switch.prestige.badge,distance=..48] run data merge entity @s {start_interpolation:-1,interpolation_duration:9,transformation:{scale:[8.4f,8.4f,8.4f],translation:[0f,0f,0f]}}
execute as @e[type=item_display,tag=switch.prestige.gem,distance=..48] run data merge entity @s {start_interpolation:-1,interpolation_duration:24,transformation:{scale:[0.6f,0.6f,0.6f],translation:[4.4f,0f,0f]}}

