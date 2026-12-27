
#> switch:welcome/journey/world/120
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/120_123
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2017.75,90.21,-5923.06],Rotation:[240.77f,25.47f],OnGround:0b}
tp 5317c4-0-0-1-0 2030.694 76.42 -5938.716 -64.684 10.426
tp 5317c4-0-0-1-1 2036.185 76.0 -5936.355 -86.323 9.216
execute as 5317c4-0-0-1-1 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-1-2 2042.093 76.0 -5950.239 -107.237 6.405
execute as 5317c4-0-0-1-2 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-1-3 2046.802 76.0 -5952.017 68.327 5.408
execute as 5317c4-0-0-1-3 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-1-4 2045.132 76.0 -5961.787 110.242 5.327
execute as 5317c4-0-0-1-4 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-1-5 2040.076 76.0 -5965.444 -69.53 4.971
execute as 5317c4-0-0-1-5 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3

