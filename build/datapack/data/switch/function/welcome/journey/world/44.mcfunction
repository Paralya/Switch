
#> switch:welcome/journey/world/44
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/42_45
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10055.4,111.15,2072.27],Rotation:[-178.27f,-11.32f],OnGround:0b}
tp 5317c4-0-0-0-0 10057.745 110.024 2063.946 -49.994 26.413
tp 5317c4-0-0-0-1 10060.679 109.0 2065.696 123.873 0.106
execute as 5317c4-0-0-0-1 at @s run data modify entity @s pose set value "crouching"
tp 5317c4-0-0-0-3 10050.806 109.0 2062.758 44.881 6.144
execute as 5317c4-0-0-0-3 at @s run particle block{block_state:"minecraft:grass_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-0-3 at @s run playsound minecraft:block.grass.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-0-4 10058.525 109.121 2059.719 176.795 -29.391
tp 5317c4-0-0-0-5 10050.465 109.0 2065.858 -416.058 8.608
execute as 5317c4-0-0-0-5 at @s run particle block{block_state:"minecraft:grass_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-0-5 at @s run playsound minecraft:block.grass.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-0-6 10065.462 110.024 2065.366 167.3 -25.542
tp 5317c4-0-0-0-7 10057.271 129.376 2031.633 0.0 0.0
execute as 5317c4-0-0-0-7 at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-7 at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-7 at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-8 10054.0 129.191 2031.497 0.0 0.0
execute as 5317c4-0-0-0-8 at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-8 at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-8 at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-9 10060.649 129.045 2031.421 0.0 0.0
execute as 5317c4-0-0-0-9 at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-9 at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-9 at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-d 10060.557 119.392 2048.969 0.0 0.0
execute as 5317c4-0-0-0-d at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-d at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-d at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-e 10052.458 119.054 2048.674 0.0 0.0
execute as 5317c4-0-0-0-e at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-e at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-e at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-f 10057.145 116.148 2046.731 0.0 0.0
execute as 5317c4-0-0-0-f at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-f at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-f at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute at @s run playsound block.note_block.harp ambient @s ^-89598 ^438949 ^ 100000 1.4142
execute at @s run playsound block.note_block.harp ambient @s ^77652 ^1162209 ^ 100000 0.8909
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1139200 ^ 100000 0.5946
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

