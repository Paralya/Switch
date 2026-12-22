
#> switch:prestige/stage/take_off
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5
#
# @within	switch:prestige/ceremony/step_28 [ in minecraft:overworld & positioned 0.5 69 0.5 ]
#

scoreboard players set #lift_left switch.data 80
data modify storage switch:prestige stage.spin set value 6
execute as @e[type=item_display,tag=switch.prestige.relic,distance=..48] run data merge entity @s {start_interpolation:-1,interpolation_duration:16,transformation:{scale:[0.5f,0.5f,0.5f],translation:[2.4f,0f,0f]}}
particle end_rod ~ ~0.2 ~ 0.6 0.1 0.6 0.2 60 force @a[tag=switch.prestige.seated]

