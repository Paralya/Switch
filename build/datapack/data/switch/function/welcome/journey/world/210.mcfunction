
#> switch:welcome/journey/world/210
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/210_212
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2046.72,77.19,-5932.52],Rotation:[165.3f,6.12f],OnGround:1b}
tp 5317c4-0-0-1-0 2045.883 76.0 -5936.828 -55.055 12.544
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-1-2 2056.469 75.676 -5954.113 -74.36 15.851
tp 5317c4-0-0-1-3 2059.204 76.0 -5954.031 109.83 25.013
tp 5317c4-0-0-1-4 2044.784 77.024 -5968.207 124.398 57.915
tp 5317c4-0-0-1-5 2044.683 76.0 -5968.307 -33.615 42.641
execute as 5317c4-0-0-1-5 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-5 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-5 at @s run particle block{block_state:"minecraft:snow_block"} 2046.5 75.5 -5966.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-5 at @s run summon block_display 2046.0 76.0 -5967.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}

