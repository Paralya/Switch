
#> switch:welcome/journey/world/280
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/278_280
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10034.17,135.6,-9956.33],Rotation:[-139.6f,3.69f],OnGround:0b}
tp 5317c4-0-0-2-0 10037.532 132.0 -9974.823 3.08 -6.226
execute as 5317c4-0-0-2-0 at @s run playsound minecraft:block.glass.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-2-1 10033.211 133.249 -9974.575 -16.596 -1.93
tp 5317c4-0-0-2-2 10042.352 133.252 -9975.216 16.233 -1.783
tp 5317c4-0-0-2-3 10038.132 134.0 -9958.901 178.358 8.296
tp 5317c4-0-0-2-4 10040.85 134.0 -9959.129 184.25 6.134
execute as 5317c4-0-0-2-4 at @s run data modify entity @s pose set value "crouching"
tp 5317c4-0-0-2-5 10028.639 114.0 -9954.253 -113.716 32.41
execute as 5317c4-0-0-2-5 at @s run particle block{block_state:"minecraft:orange_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-6 10033.164 130.0 -9959.206 -87.773 9.268
execute as 5317c4-0-0-2-6 at @s run particle block{block_state:"minecraft:green_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-7 10043.368 127.166 -9958.584 91.205 10.05
tp 5317c4-0-0-2-8 10032.114 123.122 -9958.311 -91.02 10.001

