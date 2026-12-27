
#> switch:welcome/journey/world/286
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/285_288
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10034.1,135.6,-9956.2],Rotation:[-142.0f,3.0f],OnGround:1b}
tp 5317c4-0-0-2-0 10037.276 132.0 -9974.838 3.212 -8.416
execute as 5317c4-0-0-2-0 at @s run item replace entity @s weapon.mainhand with bow
execute as 5317c4-0-0-2-0 at @s run summon arrow 10037.275991610884 133.5 -9974.83829102532 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},Motion:[-0.086d,0.569d,2.944d],crit:1b,damage:0.1d,pickup:0b}
execute as 5317c4-0-0-2-0 at @s run playsound minecraft:entity.arrow.shoot ambient @a[distance=..64] ~ ~ ~ 2 1.2
tp 5317c4-0-0-2-1 10033.539 132.121 -9974.677 -16.875 -2.449
tp 5317c4-0-0-2-2 10042.685 132.0 -9975.137 14.924 -3.697
execute as 5317c4-0-0-2-2 at @s run playsound minecraft:block.glass.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-2-3 10038.138 134.0 -9959.059 151.297 9.696
execute as 5317c4-0-0-2-3 at @s run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-4 10040.703 134.0 -9959.253 155.135 15.723
execute as 5317c4-0-0-2-4 at @s run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-4 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-2-5 10029.343 114.0 -9954.417 -87.917 8.607
execute as 5317c4-0-0-2-5 at @s run particle block{block_state:"minecraft:orange_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-6 10034.838 130.0 -9959.145 -88.03 8.795
execute as 5317c4-0-0-2-6 at @s run particle block{block_state:"minecraft:green_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-7 10041.642 126.495 -9958.619 92.47 10.787
tp 5317c4-0-0-2-8 10033.929 122.0 -9958.312 -91.666 9.469
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0

