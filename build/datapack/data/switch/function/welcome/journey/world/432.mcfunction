
#> switch:welcome/journey/world/432
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/431_433
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2076.8,124.7,2083.8],Rotation:[-147.0f,-2.0f],OnGround:0b}
tp 5317c4-0-0-3-0 2088.97 123.5 2080.02 -260.189 -3.14
tp 5317c4-0-0-3-1 2085.7 124.677 2079.495 -81.589 27.319
tp 5317c4-0-0-3-2 2084.927 123.5 2081.331 -167.638 5.36
tp 5317c4-0-0-3-3 2080.079 123.0 2080.863 -231.274 22.016
tp 5317c4-0-0-3-4 2078.748 122.5 2080.157 -67.373 -0.028
execute as 5317c4-0-0-3-4 at @s run item replace entity @s armor.head with stone[item_model="switch:welcome/horns_3"]
execute at @s run playsound entity.villager.ambient ambient @s ^0 ^320000 ^ 100000 1.1

