
#> switch:welcome/journey/world/222
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/222_223
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2047.79,77.06,-5932.36],Rotation:[184.69f,-4.0f],OnGround:1b}
tp 5317c4-0-0-1-0 2048.824 76.495 -5934.832 -58.728 29.231
tp 5317c4-0-0-1-3 2059.814 76.0 -5955.482 96.818 47.226
execute as 5317c4-0-0-1-3 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as 5317c4-0-0-1-3 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-3 at @s run particle block{block_state:"minecraft:snow_block"} 2058.5 75.5 -5955.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-3 at @s run summon block_display 2058.0 76.0 -5956.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-4 2046.456 76.0 -5969.396 21.424 6.885
tp 5317c4-0-0-1-5 2046.681 76.797 -5965.824 90.34 59.516
execute as @s at @s run playsound block.wooden_trapdoor.close ambient @s ~ ~ ~ 0.8 0.9
execute at @s run playsound block.note_block.harp ambient @s ^-26664 ^157763 ^ 100000 1.3348
execute at @s run playsound block.note_block.harp ambient @s ^70399 ^1053651 ^ 100000 0.8909
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1024000 ^ 100000 0.8909
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

