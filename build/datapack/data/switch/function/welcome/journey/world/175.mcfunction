
#> switch:welcome/journey/world/175
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/173_176
#

tp 5317c4-0-0-1-0 2043.036 76.121 -5935.437 -37.728 50.045
tp 5317c4-0-0-1-1 2044.788 77.024 -5935.021 -260.865 44.068
tp 5317c4-0-0-1-2 2048.868 77.024 -5952.871 -87.287 9.417
tp 5317c4-0-0-1-3 2054.452 76.0 -5952.424 78.519 30.1
execute as 5317c4-0-0-1-3 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as 5317c4-0-0-1-3 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-3 at @s run particle block{block_state:"minecraft:snow_block"} 2050.5 75.5 -5951.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-3 at @s run summon block_display 2050.0 76.0 -5952.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-4 2039.208 77.249 -5967.742 104.214 19.695
tp 5317c4-0-0-1-5 2035.146 76.0 -5969.058 -64.42 30.07
execute as 5317c4-0-0-1-5 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0

