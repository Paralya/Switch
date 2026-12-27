
#> switch:welcome/journey/world/132
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/131_134
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2029.75,80.76,-5932.27],Rotation:[239.13f,11.86f],OnGround:0b}
tp 5317c4-0-0-1-0 2033.92 76.0 -5937.291 -71.639 15.61
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-1-1 2039.495 76.0 -5936.331 -170.256 6.45
execute as 5317c4-0-0-1-1 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-1-2 2044.493 77.166 -5950.127 -125.793 23.521
tp 5317c4-0-0-1-3 2047.22 76.495 -5952.864 53.175 33.599
execute as 5317c4-0-0-1-3 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-3 at @s run particle block{block_state:"minecraft:snow_block"} 2044.5 75.5 -5950.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-3 at @s run summon block_display 2044.0 76.0 -5951.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-4 2044.288 76.0 -5962.353 119.514 37.445
execute as 5317c4-0-0-1-4 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-4 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-1-5 2039.72 76.797 -5965.828 -58.158 22.437

