
#> switch:welcome/journey/world/460
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/460_463
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10024.0,151.8,-11951.0],Rotation:[-90.0f,16.0f],OnGround:0b}
tp 5317c4-0-0-4-0 10050.489 141.0 -11946.17 -0.991 79.798
tp 5317c4-0-0-4-1 10042.318 141.0 -11954.384 -42.018 3.034
tp 5317c4-0-0-4-2 10044.291 141.0 -11945.504 89.075 79.188
tp 5317c4-0-0-4-3 10058.5 143.249 -11954.5 90.456 89.717
tp 5317c4-0-0-4-4 10050.508 141.0 -11956.735 179.136 79.361
tp 5317c4-0-0-4-5 10056.785 141.0 -11945.494 -89.976 80.204
execute as 5317c4-0-0-4-5 at @s run item replace entity @s weapon.mainhand with air
execute at @s run playsound block.sponge.place ambient @s ^0 ^0 ^ 100000 1

