
#> switch:welcome/journey/world/209
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/207_209
#

tp 5317c4-0-0-1-0 2045.695 76.0 -5936.975 -50.766 26.273
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-1-2 2056.345 76.121 -5954.075 -72.159 19.056
tp 5317c4-0-0-1-3 2059.125 76.0 -5953.831 109.83 25.013
execute as 5317c4-0-0-1-3 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-3 at @s run particle block{block_state:"minecraft:snow_block"} 2055.5 75.5 -5955.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-3 at @s run summon block_display 2055.0 76.0 -5956.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-4 2044.615 77.177 -5968.157 114.852 57.131
tp 5317c4-0-0-1-5 2044.493 76.0 -5968.512 -37.605 43.69
execute as 5317c4-0-0-1-5 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0

