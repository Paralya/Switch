
#> switch:welcome/journey/world/50
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/50_53
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10056.39,110.88,2071.39],Rotation:[-181.52f,-11.61f],OnGround:1b}
tp 5317c4-0-0-0-0 10058.863 109.0 2064.717 -60.577 19.553
execute as 5317c4-0-0-0-0 at @s run playsound minecraft:block.grass.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-0-1 10060.679 109.0 2065.696 121.349 -0.152
execute as 5317c4-0-0-0-1 at @s run data modify entity @s pose set value "crouching"
tp 5317c4-0-0-0-3 10049.612 110.252 2064.049 18.784 9.508
tp 5317c4-0-0-0-4 10058.615 109.0 2059.629 224.943 -4.878
execute as 5317c4-0-0-0-4 at @s run particle block{block_state:"minecraft:grass_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-0-5 10051.905 109.42 2065.802 -510.476 7.649
tp 5317c4-0-0-0-6 10065.655 109.0 2065.389 164.614 -21.339
execute as 5317c4-0-0-0-6 at @s run particle block{block_state:"minecraft:grass_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-0-7 10057.042 126.278 2036.766 0.0 0.0
execute as 5317c4-0-0-0-7 at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-7 at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-7 at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-8 10053.501 125.908 2036.494 0.0 0.0
execute as 5317c4-0-0-0-8 at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-8 at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-8 at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-9 10060.798 125.616 2036.342 0.0 0.0
execute as 5317c4-0-0-0-9 at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-9 at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-9 at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-d 10060.57 116.373 2054.154 0.0 0.0
execute as 5317c4-0-0-0-d at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-d at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-d at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-e 10051.986 115.957 2053.791 0.0 0.0
execute as 5317c4-0-0-0-e at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-e at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-e at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-f 10057.063 112.38 2051.4 0.0 0.0
execute as 5317c4-0-0-0-f at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-f at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-f at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]

