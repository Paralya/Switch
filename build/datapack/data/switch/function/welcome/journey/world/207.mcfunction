
#> switch:welcome/journey/world/207
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/207_209
#

tp 5317c4-0-0-1-0 2045.441 76.0 -5937.215 -40.444 60.04
execute as 5317c4-0-0-1-0 at @s run data modify entity @s pose set value "standing"
tp 5317c4-0-0-1-2 2056.06 76.797 -5953.986 -70.812 18.182
tp 5317c4-0-0-1-3 2058.947 76.0 -5953.437 104.528 37.493
execute as 5317c4-0-0-1-3 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-3 at @s run particle block{block_state:"minecraft:snow_block"} 2055.5 75.5 -5954.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-3 at @s run summon block_display 2055.0 76.0 -5955.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-4 2044.294 77.249 -5968.06 112.36 56.81
tp 5317c4-0-0-1-5 2044.02 76.0 -5968.844 -41.926 42.36
execute as 5317c4-0-0-1-5 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-5 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-5 at @s run particle block{block_state:"minecraft:snow_block"} 2045.5 75.5 -5966.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-5 at @s run summon block_display 2045.0 76.0 -5967.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}

