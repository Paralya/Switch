
#> switch:prestige/stage/converge
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5
#
# @within	switch:prestige/ceremony/step_46 [ in minecraft:overworld & positioned 0.5 69 0.5 ]
#

execute as @e[type=item_display,tag=switch.prestige.relic,distance=..48] run data merge entity @s {start_interpolation:-1,interpolation_duration:30,transformation:{scale:[0.05f,0.05f,0.05f],translation:[0f,0f,0f]}}
data modify storage switch:prestige stage.spin set value 17

