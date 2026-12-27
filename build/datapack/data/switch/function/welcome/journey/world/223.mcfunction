
#> switch:welcome/journey/world/223
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/222_223
#

tp 5317c4-0-0-1-0 2049.061 76.121 -5934.677 -58.418 28.948
tp 5317c4-0-0-1-2 2056.7 73.0 -5954.302 -101.844 -49.387
tp 5317c4-0-0-1-3 2059.843 76.0 -5955.55 96.818 47.226
tp 5317c4-0-0-1-4 2046.471 76.0 -5969.408 9.723 -11.359
tp 5317c4-0-0-1-5 2046.845 76.495 -5965.711 95.743 59.381
execute as 5317c4-0-0-1-5 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-5 at @s run particle block{block_state:"minecraft:snow_block"} 2044.5 75.5 -5966.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-5 at @s run summon block_display 2044.0 76.0 -5967.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute at @s run playsound block.note_block.harp ambient @s ^-340480 ^1230566 ^ 100000 1.5874

