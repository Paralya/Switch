
#> switch:prestige/stage/offering/land
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5
#
# @within	switch:prestige/ceremony/step_116 [ in minecraft:overworld & positioned 0.5 69 0.5 ]
#

execute as @e[type=item_display,tag=switch.prestige.gift,distance=..48] run data merge entity @s {start_interpolation:-1,interpolation_duration:3,transformation:{scale:[0.55f,0.55f,0.55f],translation:[0f,-0.74f,0f]}}
execute as @e[type=mannequin,tag=switch.prestige.body,distance=..48] at @s run rotate @s 180 0
execute at @e[type=mannequin,tag=switch.prestige.body,distance=..48] run particle item{item:{id:"stone",components:{"minecraft:item_model":"switch:sapphire"}}} ~0 ~0.32 ~-0.72 0.1 0.05 0.1 0.12 14 force @a[tag=switch.prestige.seated]
execute at @e[type=mannequin,tag=switch.prestige.body,distance=..48] run particle end_rod ~0 ~0.32 ~-0.72 0.05 0.05 0.05 0.05 4 force @a[tag=switch.prestige.seated]

