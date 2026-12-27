
#> switch:welcome/journey/world/486
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/486_489
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10040.55,144.54,-11950.3],Rotation:[-92.18f,6.1f],OnGround:1b}
tp 5317c4-0-0-4-0 10050.426 141.0 -11949.655 3.98 75.288
execute as 5317c4-0-0-4-0 at @s run data modify entity @s pose set value "standing"
tp 5317c4-0-0-4-1 10041.184 141.0 -11954.297 -61.514 3.509
tp 5317c4-0-0-4-2 10046.298 141.0 -11945.561 89.191 78.316
tp 5317c4-0-0-4-4 10050.561 142.024 -11956.128 274.448 -13.865
tp 5317c4-0-0-4-5 10056.273 141.0 -11945.079 -264.088 2.673
execute at @s run playsound entity.arrow.hit ambient @s ^0 ^320000 ^ 100000 1

