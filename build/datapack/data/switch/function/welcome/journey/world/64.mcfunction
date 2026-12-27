
#> switch:welcome/journey/world/64
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/61_64
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10056.7,110.5,2070.25],Rotation:[-181.5f,-13.41f],OnGround:0b}
tp 5317c4-0-0-0-0 10058.97 109.0 2064.796 -61.768 15.186
kill 5317c4-0-0-0-1
tp 5317c4-0-0-0-3 10049.9 110.249 2064.705 -136.479 14.221
tp 5317c4-0-0-0-4 10062.23 109.0 2060.029 321.37 27.672
execute as 5317c4-0-0-0-4 at @s run particle block{block_state:"minecraft:grass_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-0-4 at @s run playsound minecraft:block.grass.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-0-5 10054.002 109.0 2062.401 -517.371 9.054
execute as 5317c4-0-0-0-5 at @s run particle block{block_state:"minecraft:grass_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-0-6 10063.428 109.495 2062.323 20.23 33.811
tp 5317c4-0-0-0-7 10056.508 119.048 2048.742 0.0 0.0
execute as 5317c4-0-0-0-7 at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-7 at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-7 at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-8 10052.335 118.246 2048.153 0.0 0.0
execute as 5317c4-0-0-0-8 at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-8 at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-8 at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-9 10061.146 117.613 2047.824 0.0 0.0
execute as 5317c4-0-0-0-9 at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-9 at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-9 at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-a 10057.5 129.35 2031.622 0.0 0.0
execute as 5317c4-0-0-0-a at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-a at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-a at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-b 10053.946 129.29 2031.555 0.0 0.0
execute as 5317c4-0-0-0-b at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-b at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-b at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-c 10060.713 129.215 2031.532 0.0 0.0
execute as 5317c4-0-0-0-c at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-c at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-c at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-d 10060.601 109.328 2066.252 0.0 0.0
execute as 5317c4-0-0-0-d at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-d at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-d at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-d at @s run data modify entity @s view_range set value 0f
execute as 5317c4-0-0-0-d at @s run particle explosion ~ ~-0.475 ~ 0.25 0.25 0.25 1 5 force @a[distance=..100]
execute as 5317c4-0-0-0-d at @s run playsound switch:explosion ambient @a[distance=..64] ~ ~ ~ 0.35 1 0.12
tp 5317c4-0-0-0-e 10060.5 132.475 2026.5 0.0 0.0

