
#> switch:welcome/journey/world/108
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/107_109
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10057.2,110.4,2070.41],Rotation:[-180.0f,-12.88f],OnGround:0b}
tp 5317c4-0-0-0-0 10054.205 109.0 2065.576 -295.247 14.056
execute as 5317c4-0-0-0-0 at @s run particle block{block_state:"minecraft:grass_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-0-0 at @s run playsound minecraft:block.grass.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-0-3 10053.908 109.0 2061.119 -173.809 -32.236
tp 5317c4-0-0-0-5 10057.302 109.0 2059.196 -456.427 25.686
tp 5317c4-0-0-0-6 10065.463 109.0 2063.073 -9.372 10.53
execute as 5317c4-0-0-0-6 at @s run particle block{block_state:"minecraft:grass_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-0-d 10055.798 116.815 2052.032 0.0 0.0
execute as 5317c4-0-0-0-d at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-d at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-d at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-e 10060.138 115.835 2051.46 0.0 0.0
execute as 5317c4-0-0-0-e at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-e at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-e at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-f 10052.862 117.402 2052.387 0.0 0.0
execute as 5317c4-0-0-0-f at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-f at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-f at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as @s at @s run playsound block.wooden_trapdoor.close ambient @s ~ ~ ~ 0.8 1.2

