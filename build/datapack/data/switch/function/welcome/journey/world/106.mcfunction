
#> switch:welcome/journey/world/106
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/104_106
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10057.2,110.4,2070.38],Rotation:[-180.0f,-13.15f],OnGround:1b}
tp 5317c4-0-0-0-0 10054.718 109.495 2065.416 -294.122 17.617
tp 5317c4-0-0-0-3 10053.908 109.495 2061.119 -173.796 -31.836
tp 5317c4-0-0-0-5 10057.302 109.0 2059.196 -456.994 25.838
tp 5317c4-0-0-0-6 10065.278 109.0 2062.539 -12.862 16.182
execute as 5317c4-0-0-0-6 at @s run particle block{block_state:"minecraft:grass_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-0-d 10055.911 117.859 2050.33 0.0 0.0
execute as 5317c4-0-0-0-d at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-d at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-d at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-e 10060.162 116.945 2049.796 0.0 0.0
execute as 5317c4-0-0-0-e at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-e at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-e at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-f 10052.971 118.407 2050.661 0.0 0.0
execute as 5317c4-0-0-0-f at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-f at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-f at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as @s at @s run playsound block.wooden_trapdoor.close ambient @s ~ ~ ~ 0.8 1.5

