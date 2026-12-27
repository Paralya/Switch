
#> switch:welcome/journey/world/103
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/101_103
#

tp 5317c4-0-0-0-0 10055.488 110.177 2065.207 -292.02 16.748
tp 5317c4-0-0-0-3 10053.908 110.177 2061.119 -175.243 -31.529
tp 5317c4-0-0-0-5 10057.302 109.0 2059.196 -457.971 25.235
tp 5317c4-0-0-0-6 10064.846 109.495 2062.015 -17.426 18.631
tp 5317c4-0-0-0-a 10057.5 109.039 2064.915 0.0 0.0
execute as 5317c4-0-0-0-a at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-a at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-a at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-a at @s run data modify entity @s view_range set value 0f
execute as 5317c4-0-0-0-a at @s run particle explosion ~ ~-0.475 ~ 0.25 0.25 0.25 1 5 force @a[distance=..100]
execute as 5317c4-0-0-0-a at @s run playsound switch:explosion ambient @a[distance=..64] ~ ~ ~ 0.35 1 0.12
execute as 5317c4-0-0-0-b at @s run tp @s ~ ~-400 ~
kill 5317c4-0-0-0-c
tp 5317c4-0-0-0-d 10056.082 119.425 2047.777 0.0 0.0
execute as 5317c4-0-0-0-d at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-d at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-d at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-e 10060.199 118.609 2047.3 0.0 0.0
execute as 5317c4-0-0-0-e at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-e at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-e at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-f 10053.135 119.914 2048.072 0.0 0.0
execute as 5317c4-0-0-0-f at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-f at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-f at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute at @s run playsound block.note_block.harp ambient @s ^-5337 ^159911 ^ 100000 1.0595
execute at @s run playsound block.note_block.harp ambient @s ^-475735 ^1345577 ^ 100000 1.7818
execute at @s run playsound block.note_block.harp ambient @s ^211206 ^1034663 ^ 100000 0.7071
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1024000 ^ 100000 1.4142
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

