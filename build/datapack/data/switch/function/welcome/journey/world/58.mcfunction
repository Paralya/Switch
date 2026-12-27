
#> switch:welcome/journey/world/58
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/57_60
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10056.79,110.65,2070.65],Rotation:[-182.87f,-12.24f],OnGround:1b}
tp 5317c4-0-0-0-0 10058.97 109.0 2064.796 -62.462 15.114
tp 5317c4-0-0-0-1 10060.679 109.0 2065.696 118.652 11.72
execute as 5317c4-0-0-0-1 at @s run data modify entity @s pose set value "standing"
tp 5317c4-0-0-0-3 10048.764 109.0 2065.556 -65.085 0.358
execute as 5317c4-0-0-0-3 at @s run particle block{block_state:"minecraft:grass_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-0-4 10060.749 110.177 2059.486 311.612 24.479
tp 5317c4-0-0-0-5 10053.132 109.797 2064.024 -514.602 16.232
tp 5317c4-0-0-0-6 10064.391 110.166 2063.541 141.556 9.574
tp 5317c4-0-0-0-7 10056.737 122.146 2043.61 0.0 0.0
execute as 5317c4-0-0-0-7 at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-7 at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-7 at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-8 10052.834 121.53 2043.156 0.0 0.0
execute as 5317c4-0-0-0-8 at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-8 at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-8 at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-9 10060.997 121.043 2042.903 0.0 0.0
execute as 5317c4-0-0-0-9 at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-9 at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-9 at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-d 10060.588 112.347 2061.067 0.0 0.0
execute as 5317c4-0-0-0-d at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-d at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-d at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-e 10051.358 111.827 2060.614 0.0 0.0
execute as 5317c4-0-0-0-e at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-e at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-e at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-f 10056.954 107.357 2057.625 0.0 0.0
execute as 5317c4-0-0-0-f at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-f at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-f at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-f at @s run data modify entity @s view_range set value 0f
execute as 5317c4-0-0-0-f at @s run particle explosion ~ ~-0.475 ~ 0.25 0.25 0.25 1 5 force @a[distance=..100]
execute as 5317c4-0-0-0-f at @s run playsound switch:explosion ambient @a[distance=..64] ~ ~ ~ 0.35 1 0.12
execute at @s run playsound block.note_block.harp ambient @s ^-119676 ^1190801 ^ 100000 1.1892
execute at @s run playsound block.note_block.harp ambient @s ^-389973 ^1409445 ^ 100000 1.5874
execute at @s run playsound block.note_block.harp ambient @s ^38808 ^1164153 ^ 100000 0.9439
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

