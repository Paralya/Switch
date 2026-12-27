
#> switch:welcome/journey/world/102
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/101_103
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10057.17,110.4,2070.28],Rotation:[-180.0f,-14.15f],OnGround:1b}
tp 5317c4-0-0-0-0 10055.744 110.252 2065.146 -291.117 15.502
tp 5317c4-0-0-0-3 10053.908 110.252 2061.119 -175.926 -31.283
tp 5317c4-0-0-0-5 10057.302 109.0 2059.196 -458.014 25.312
tp 5317c4-0-0-0-6 10064.695 109.797 2061.901 -21.062 20.079
tp 5317c4-0-0-0-a 10057.5 109.559 2064.062 0.0 0.0
execute as 5317c4-0-0-0-a at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-a at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-a at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-b 10050.438 109.118 2063.567 0.0 0.0
execute as 5317c4-0-0-0-b at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-b at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-b at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-b at @s run data modify entity @s view_range set value 0f
execute as 5317c4-0-0-0-b at @s run particle explosion ~ ~-0.475 ~ 0.25 0.25 0.25 1 5 force @a[distance=..100]
execute as 5317c4-0-0-0-b at @s run playsound switch:explosion ambient @a[distance=..64] ~ ~ ~ 0.35 1 0.12
execute as 5317c4-0-0-0-c at @s run tp @s ~ ~-400 ~
tp 5317c4-0-0-0-d 10056.138 119.947 2046.926 0.0 0.0
execute as 5317c4-0-0-0-d at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-d at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-d at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-e 10060.211 119.163 2046.468 0.0 0.0
execute as 5317c4-0-0-0-e at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-e at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-e at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
tp 5317c4-0-0-0-f 10053.189 120.416 2047.209 0.0 0.0
execute as 5317c4-0-0-0-f at @s run particle ash ~ ~ ~ 0.5 0.5 0.5 0.01 5 force @a[distance=..100]
execute as 5317c4-0-0-0-f at @s run particle flame ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]
execute as 5317c4-0-0-0-f at @s run particle smoke ~ ~ ~ 0.5 0.5 0.5 0.01 2 force @a[distance=..100]

