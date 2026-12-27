
#> switch:welcome/journey/world/26
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/23_26
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10049.5,113.8,2077.5],Rotation:[-167.0f,-7.0f],OnGround:1b}
tp 5317c4-0-0-0-0 10054.713 109.0 2063.089 -176.26 -29.36
tp 5317c4-0-0-0-1 10060.679 110.001 2065.696 176.116 -26.437
tp 5317c4-0-0-0-2 10062.334 109.0 2061.323 -234.181 -1.651
execute as 5317c4-0-0-0-2 at @s run particle block{block_state:"minecraft:grass_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-0-3 10051.349 109.0 2062.678 189.185 -28.771
tp 5317c4-0-0-0-4 10058.522 109.0 2059.723 176.408 -29.924
tp 5317c4-0-0-0-5 10051.068 109.0 2061.485 -317.625 9.189
execute as 5317c4-0-0-0-5 at @s run particle block{block_state:"minecraft:grass_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-0-5 at @s run playsound minecraft:block.grass.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-0-6 10064.234 109.797 2064.57 168.752 -26.254
tp 5317c4-0-0-0-8 10062.209 109.35 2068.527 0.0 0.0
execute as 5317c4-0-0-0-8 at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-8 at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-8 at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-8 at @s run data modify entity @s view_range set value 0f
execute as 5317c4-0-0-0-8 at @s run particle explosion ~ ~-0.475 ~ 0.25 0.25 0.25 1 5 force @a[distance=..100]
execute as 5317c4-0-0-0-8 at @s run playsound switch:explosion ambient @a[distance=..64] ~ ~ ~ 0.35 1 0.12
tp 5317c4-0-0-0-a 10055.995 117.422 2050.061 0.0 0.0
execute as 5317c4-0-0-0-a at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-a at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-a at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-b 10060.299 117.098 2049.899 0.0 0.0
execute as 5317c4-0-0-0-b at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-b at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-b at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-c 10049.453 115.893 2048.49 0.0 0.0
execute as 5317c4-0-0-0-c at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-c at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-c at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-d 10060.518 128.449 2033.413 0.0 0.0
execute as 5317c4-0-0-0-d at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-d at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-d at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-e 10053.872 128.345 2033.323 0.0 0.0
execute as 5317c4-0-0-0-e at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-e at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-e at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-f 10057.391 127.451 2032.725 0.0 0.0
execute as 5317c4-0-0-0-f at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-f at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-f at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute at @s run playsound block.note_block.harp ambient @s ^-53333 ^150849 ^ 100000 1.7818
execute at @s run playsound block.note_block.harp ambient @s ^316804 ^1007359 ^ 100000 0.5946
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1024000 ^ 100000 0.5946
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

