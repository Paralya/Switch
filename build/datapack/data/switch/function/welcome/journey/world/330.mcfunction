
#> switch:welcome/journey/world/330
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/328_330
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10033.71,115.15,-9954.41],Rotation:[-109.94f,4.14f],OnGround:1b}
tp 5317c4-0-0-2-0 10030.506 132.0 -9974.59 -17.138 43.922
tp 5317c4-0-0-2-1 10028.518 132.0 -9974.779 -26.474 36.385
tp 5317c4-0-0-2-2 10041.075 132.0 -9975.565 13.035 43.526
tp 5317c4-0-0-2-3 10036.256 114.0 -9956.766 315.446 8.439
tp 5317c4-0-0-2-4 10038.365 114.0 -9955.708 121.859 15.903
tp 5317c4-0-0-2-5 10039.522 114.0 -9953.918 -227.324 1.946
execute as 5317c4-0-0-2-5 at @s run data modify entity @s pose set value "crouching"
tp 5317c4-0-0-2-6 10037.809 130.0 -9957.701 53.311 82.346
tp 5317c4-0-0-2-7 10030.061 126.0 -9958.717 92.479 10.291
execute as 5317c4-0-0-2-7 at @s run particle block{block_state:"minecraft:light_blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-8 10046.399 122.0 -9958.498 -93.618 10.464
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as @s at @s run playsound block.wooden_trapdoor.close ambient @s ~ ~ ~ 0.8 1.5

