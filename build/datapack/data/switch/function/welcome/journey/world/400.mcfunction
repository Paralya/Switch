
#> switch:welcome/journey/world/400
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/397_400
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2074.28,123.8,2080.11],Rotation:[-83.24f,-26.0f],OnGround:0b}
tp 5317c4-0-0-3-0 2087.196 125.252 2080.332 -141.062 -9.432
tp 5317c4-0-0-3-2 2084.927 123.5 2081.331 -120.729 -14.109
tp 5317c4-0-0-3-3 2080.079 123.0 2080.863 -104.333 -6.772
execute as 5317c4-0-0-3-3 at @s run data modify entity @s pose set value "crouching"
tp 5317c4-0-0-3-4 2075.888 122.5 2080.889 -245.728 9.902

