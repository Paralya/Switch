
#> switch:welcome/journey/world/390
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/390_392
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2074.15,123.81,2080.1],Rotation:[-84.25f,-25.07f],OnGround:1b}
tp 5317c4-0-0-3-0 2084.883 124.252 2080.768 -97.626 13.003
tp 5317c4-0-0-3-1 2083.242 123.42 2079.5 -91.801 3.889
tp 5317c4-0-0-3-2 2083.883 124.177 2081.37 -94.239 -4.466
tp 5317c4-0-0-3-3 2080.079 123.0 2080.863 -123.51 -7.834
execute as 5317c4-0-0-3-4 at @s run item replace entity @s armor.head with stone[item_model="switch:welcome/horns_7"]
execute at @s run playsound block.sniffer_egg.hatch ambient @s ^0 ^880000 ^ 100000 0.9

