
#> switch:welcome/journey/world/494
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/494_497
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10043.14,143.82,-11950.21],Rotation:[-91.11f,6.74f],OnGround:1b}
tp 5317c4-0-0-4-0 10050.009 141.2 -11949.629 117.43 2.846
execute as 5317c4-0-0-4-0 at @s run damage @s 1
tp 5317c4-0-0-4-1 10041.184 141.0 -11954.297 -60.462 3.001
tp 5317c4-0-0-4-2 10046.561 141.0 -11945.569 88.986 77.971
execute as 5317c4-0-0-4-2 at @s run data modify entity @s pose set value "standing"
tp 5317c4-0-0-4-3 10058.5 145.024 -11954.5 87.67 85.938
tp 5317c4-0-0-4-4 10050.564 141.0 -11956.656 287.988 -19.063
tp 5317c4-0-0-4-5 10056.875 141.0 -11945.097 -236.729 3.55
execute as 5317c4-0-0-4-5 at @s run particle gust_emitter_small 10050.9 142 -11948.8 0 0 0 0 1 force @a[distance=..64]
execute as 5317c4-0-0-4-5 at @s run kill @e[type=item_display,tag=switch.welcome.prop,x=10050.9,y=142,z=-11948.8,distance=..0.5]

