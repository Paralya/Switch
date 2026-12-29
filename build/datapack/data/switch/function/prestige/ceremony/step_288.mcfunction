
#> switch:prestige/ceremony/step_288
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 5 run execute as @e[type=block_display,tag=switch.prestige.tie] run data merge entity @s {start_interpolation:-1,interpolation_duration:5,transformation:{left_rotation:[0f,0f,0.7071f,0.7071f],right_rotation:[0f,0f,0f,1f],scale:[1.6f,0.64f,1.6f],translation:[0.64f,-1.52f,-0.8f]}}
scoreboard players add #ceremony_step switch.data 1

