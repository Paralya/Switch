
#> switch:prestige/ceremony/step_145
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 1 run execute as @e[type=item_display,tag=switch.prestige.gift,distance=..48] run data merge entity @s {start_interpolation:-1,interpolation_duration:4,transformation:{scale:[0.55f,0.55f,0.55f],translation:[0f,-0.9f,0f]}}
scoreboard players add #ceremony_step switch.data 1

