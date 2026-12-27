
#> switch:welcome/journey/world/438
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/437_439
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2077.1,124.67,2083.73],Rotation:[-146.69f,-2.0f],OnGround:1b}
tp 5317c4-0-0-3-0 2088.97 123.5 2080.02 -259.476 -9.247
tp 5317c4-0-0-3-2 2084.927 123.5 2081.331 -167.663 5.35
tp 5317c4-0-0-3-4 2078.838 122.5 2080.15 -59.78 -12.936
execute as 5317c4-0-0-3-4 at @s run data modify entity @s pose set value "standing"

