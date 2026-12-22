
#> switch:prestige/stage/relics
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5
#
# @within	switch:prestige/ceremony/step_9 [ in minecraft:overworld & positioned 0.5 69 0.5 ]
#

execute as @e[type=item_display,tag=switch.prestige.relic,distance=..48] run data merge entity @s {start_interpolation:-1,interpolation_duration:24,transformation:{scale:[1.4f,1.4f,1.4f],translation:[5f,8.5f,0f]}}
particle end_rod ~ ~2 ~ 0.3 1.5 0.3 0.12 60 force @a[tag=switch.prestige.seated]

