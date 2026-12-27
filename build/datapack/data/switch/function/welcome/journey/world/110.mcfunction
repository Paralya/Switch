
#> switch:welcome/journey/world/110
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/110_111
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10057.2,110.4,2070.43],Rotation:[-180.0f,-12.67f],OnGround:1b}
tp 5317c4-0-0-0-0 10053.551 109.0 2065.832 -296.238 10.619
execute as 5317c4-0-0-0-0 at @s run particle block{block_state:"minecraft:grass_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-0-3 10053.908 109.0 2061.119 -173.881 -32.321
tp 5317c4-0-0-0-5 10057.302 109.0 2059.196 -456.4 25.868
tp 5317c4-0-0-0-6 10065.577 109.0 2063.621 -6.731 10.088
execute as 5317c4-0-0-0-6 at @s run particle block{block_state:"minecraft:grass_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-0-d 10055.684 115.771 2053.734 0.0 0.0
execute as 5317c4-0-0-0-d at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-d at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-d at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-e 10060.114 114.726 2053.124 0.0 0.0
execute as 5317c4-0-0-0-e at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-e at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-e at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-f 10052.752 116.397 2054.112 0.0 0.0
execute as 5317c4-0-0-0-f at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-f at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-f at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as @s at @s run playsound block.wooden_trapdoor.close ambient @s ~ ~ ~ 0.8 0.9
execute at @s run playsound block.note_block.harp ambient @s ^-15999 ^159198 ^ 100000 1.1892
execute at @s run playsound block.note_block.harp ambient @s ^316804 ^1007359 ^ 100000 0.5946
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1024000 ^ 100000 0.9439
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

