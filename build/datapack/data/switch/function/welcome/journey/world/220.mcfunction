
#> switch:welcome/journey/world/220
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/219_221
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2047.64,77.07,-5932.51],Rotation:[181.03f,-4.0f],OnGround:0b}
tp 5317c4-0-0-1-0 2048.35 77.024 -5935.144 -58.182 27.289
tp 5317c4-0-0-1-2 2056.7 73.0 -5954.302 -98.958 -47.715
tp 5317c4-0-0-1-3 2059.747 76.495 -5955.325 87.615 52.637
execute as 5317c4-0-0-1-3 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-3 at @s run particle block{block_state:"minecraft:snow_block"} 2057.5 75.5 -5955.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-3 at @s run summon block_display 2057.0 76.0 -5956.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-4 2046.378 76.0 -5969.333 49.589 49.539
tp 5317c4-0-0-1-5 2046.361 77.177 -5966.115 48.952 55.947
execute as @s at @s run playsound block.wooden_trapdoor.close ambient @s ~ ~ ~ 0.8 1.2

