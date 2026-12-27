
#> switch:welcome/journey/world/490
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/490_493
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10041.97,144.1,-11950.28],Rotation:[-92.6f,6.09f],OnGround:1b}
tp 5317c4-0-0-4-0 10050.273 141.0 -11949.059 109.767 5.171
tp 5317c4-0-0-4-1 10041.184 141.0 -11954.297 -61.17 3.106
tp 5317c4-0-0-4-2 10046.298 141.0 -11945.565 89.5 78.129
tp 5317c4-0-0-4-3 10058.5 145.166 -11954.5 90.327 88.022
execute as 5317c4-0-0-4-3 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-4-3 at @s run summon block_display 10058.0 144.0 -11955.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:honeycomb_block"}
tp 5317c4-0-0-4-4 10050.603 141.0 -11956.629 280.931 -11.393
tp 5317c4-0-0-4-5 10056.138 141.0 -11945.008 -251.5 3.479
execute as 5317c4-0-0-4-5 at @s run execute positioned 10055.6 142.4 -11945.4 run tp @e[type=item_display,tag=switch.welcome.prop,distance=..0.5] 10050.9 142 -11948.8
execute at @s run playsound entity.wind_charge.throw ambient @s ^0 ^640000 ^ 100000 1

