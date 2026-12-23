
#> switch:competitive/stalls/papers/boost/step_5
#
# @executed	in switch:game
#
# @within	switch:competitive/stalls/papers/boost/tick
#

execute at @e[tag=switch.competitive.stall.tool.boost,limit=1] run particle firework ~ ~ ~ 0.1 0.1 0.1 0.08 14 force @a[tag=!detached,scores={switch.competitive.looked_at=35}]
data merge entity @e[tag=switch.competitive.stall.tool.boost,limit=1] {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute as @a[tag=!detached,scores={switch.competitive.looked_at=35}] at @s run playsound minecraft:entity.firework_rocket.twinkle ambient @s ~ ~ ~ 0.35 1.3
scoreboard players add #shop_boost_step switch.data 1

