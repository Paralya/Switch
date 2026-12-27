
#> switch:welcome/journey/world/104
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/104_106
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10057.19,110.4,2070.34],Rotation:[-180.0f,-13.59f],OnGround:0b}
tp 5317c4-0-0-0-0 10055.232 110.024 2065.272 -292.839 17.501
tp 5317c4-0-0-0-3 10053.908 110.024 2061.119 -174.933 -31.707
tp 5317c4-0-0-0-5 10057.302 109.0 2059.196 -457.856 25.181
tp 5317c4-0-0-0-6 10064.989 109.121 2062.144 -13.789 17.687
execute as 5317c4-0-0-0-a at @s run tp @s ~ ~-400 ~
kill 5317c4-0-0-0-b
tp 5317c4-0-0-0-d 10056.025 118.903 2048.628 0.0 0.0
execute as 5317c4-0-0-0-d at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-d at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-d at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-e 10060.186 118.054 2048.132 0.0 0.0
execute as 5317c4-0-0-0-e at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-e at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-e at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-f 10053.08 119.412 2048.935 0.0 0.0
execute as 5317c4-0-0-0-f at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-f at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-f at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute at @s run playsound block.note_block.harp ambient @s ^-340480 ^1230566 ^ 100000 1.5874

