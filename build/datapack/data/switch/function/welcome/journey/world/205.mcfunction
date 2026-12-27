
#> switch:welcome/journey/world/205
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/204_206
#

tp 5317c4-0-0-1-0 2045.422 76.0 -5937.237 -39.487 63.209
execute as 5317c4-0-0-1-0 at @s run data modify entity @s pose set value "crouching"
tp 5317c4-0-0-1-2 2055.716 77.177 -5953.88 -73.596 4.078
tp 5317c4-0-0-1-3 2058.668 76.0 -5953.081 103.12 40.981
execute as 5317c4-0-0-1-3 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as 5317c4-0-0-1-3 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-3 at @s run particle block{block_state:"minecraft:snow_block"} 2055.5 75.5 -5953.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-3 at @s run summon block_display 2055.0 76.0 -5954.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-4 2043.99 77.001 -5967.977 91.729 54.642
tp 5317c4-0-0-1-5 2043.429 76.121 -5968.926 -58.194 43.401
execute at @s run playsound block.note_block.harp ambient @s ^-149334 ^422378 ^ 100000 1.7818
execute at @s run playsound block.note_block.harp ambient @s ^-438809 ^1113453 ^ 100000 1.8877
execute at @s run playsound block.note_block.harp ambient @s ^-48776 ^1461586 ^ 100000 1.0595
execute at @s run playsound block.note_block.harp ambient @s ^155307 ^1154400 ^ 100000 0.7937
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1139200 ^ 100000 0.7937
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

