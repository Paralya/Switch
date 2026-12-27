
#> switch:welcome/journey/world/670
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/670_671
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6059.8,121.71,10047.51],Rotation:[0.0f,1.13f],OnGround:1b}
tp 5317c4-0-0-5-0 6059.465 120.0 10051.013 -175.624 9.115
execute as 5317c4-0-0-5-0 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-1 6060.084 120.0 10053.908 -189.925 11.945
execute as 5317c4-0-0-5-1 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-2 6058.544 121.577 10057.596 189.217 19.486
tp 5317c4-0-0-5-3 6060.361 121.072 10057.762 167.013 18.271
tp 5317c4-0-0-5-4 6058.247 120.0 10052.382 -1.263 -13.129
execute as 5317c4-0-0-5-4 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-5 6061.249 120.0 10052.305 9.218 -7.508
execute as 5317c4-0-0-5-5 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as @s at @s run playsound block.wooden_trapdoor.close ambient @s ~ ~ ~ 0.8 0.9
execute at @s run playsound block.note_block.harp ambient @s ^10667 ^159644 ^ 100000 0.8909
execute at @s run playsound block.note_block.harp ambient @s ^-285432 ^1398366 ^ 100000 1.4142
execute at @s run playsound block.note_block.bass ambient @s ^0 ^960000 ^ 100000 0.8909
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.snare ambient @s ^0 ^1312000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

