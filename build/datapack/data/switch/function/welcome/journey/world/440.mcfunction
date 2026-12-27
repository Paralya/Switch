
#> switch:welcome/journey/world/440
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/440_442
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2077.17,124.65,2083.68],Rotation:[-146.49f,-2.0f],OnGround:0b}
tp 5317c4-0-0-3-0 2088.97 123.5 2080.02 -259.739 0.024
tp 5317c4-0-0-3-1 2085.7 123.5 2079.495 -80.14 10.378
tp 5317c4-0-0-3-2 2084.927 123.5 2081.331 -167.878 5.443
tp 5317c4-0-0-3-3 2080.079 123.0 2080.863 -240.32 35.338
execute as 5317c4-0-0-3-3 at @s run data modify entity @s pose set value "crouching"
tp 5317c4-0-0-3-4 2078.838 122.5 2080.15 -55.477 -13.057

