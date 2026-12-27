
#> switch:welcome/journey/world/243
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/243_246
#

tp 5317c4-0-0-2-0 10035.463 132.0 -9974.759 -29.778 -7.057
tp 5317c4-0-0-2-1 10028.117 132.0 -9975.038 7.669 -18.232
tp 5317c4-0-0-2-2 10041.502 132.0 -9975.094 -30.19 -4.326
tp 5317c4-0-0-2-3 10042.896 135.122 -9958.832 89.041 13.757
tp 5317c4-0-0-2-4 10049.211 134.42 -9959.29 87.424 9.072
tp 5317c4-0-0-2-5 10026.774 138.0 -9959.055 -87.75 7.844
execute as 5317c4-0-0-2-5 at @s run particle block{block_state:"minecraft:orange_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-5 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-2-6 10023.91 130.0 -9959.438 -118.099 4.451
execute as 5317c4-0-0-2-6 at @s run particle block{block_state:"minecraft:green_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-7 10053.0 126.0 -9958.8 90.364 7.931
tp 5317c4-0-0-2-8 10021.559 122.0 -9958.577 -87.481 8.61
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as @s at @s run playsound block.wooden_trapdoor.open ambient @s ~ ~ ~ 1 1.4

