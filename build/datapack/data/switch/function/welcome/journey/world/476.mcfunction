
#> switch:welcome/journey/world/476
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/475_478
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10036.09,146.71,-11950.36],Rotation:[-86.23f,9.84f],OnGround:0b}
tp 5317c4-0-0-4-0 10050.443 141.0 -11948.518 -1.017 79.14
tp 5317c4-0-0-4-1 10041.49 141.0 -11954.35 -53.192 2.5
tp 5317c4-0-0-4-2 10045.293 141.0 -11945.53 88.86 78.853
tp 5317c4-0-0-4-3 10058.5 144.252 -11954.5 88.278 87.594
execute as 5317c4-0-0-4-3 at @s run item replace entity @s weapon.mainhand with honeycomb_block
tp 5317c4-0-0-4-4 10050.534 141.0 -11955.703 178.789 79.148
tp 5317c4-0-0-4-5 10055.712 141.0 -11945.484 -89.973 79.077
execute at @s run playsound entity.item.pickup ambient @s ^0 ^960000 ^ 100000 0.8

