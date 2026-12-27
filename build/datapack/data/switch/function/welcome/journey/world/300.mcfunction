
#> switch:welcome/journey/world/300
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/300_303
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10033.0,134.6,-9955.2],Rotation:[-96.0f,10.0f],OnGround:0b}
tp 5317c4-0-0-2-0 10035.028 132.121 -9974.757 -5.348 -2.792
tp 5317c4-0-0-2-1 10032.554 132.0 -9974.293 -20.034 -8.13
tp 5317c4-0-0-2-2 10042.331 132.797 -9975.248 16.194 -2.034
tp 5317c4-0-0-2-3 10036.501 132.473 -9953.719 170.875 7.983
tp 5317c4-0-0-2-4 10036.855 135.122 -9959.384 86.63 13.93
execute as 5317c4-0-0-2-4 at @s run playsound minecraft:entity.player.hurt ambient @a[distance=..64] ~ ~ ~ 0.6
tp 5317c4-0-0-2-5 10032.446 114.0 -9954.473 -85.265 8.506
execute as 5317c4-0-0-2-5 at @s run particle block{block_state:"minecraft:orange_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-6 10037.89 130.0 -9958.644 -4.192 -42.862
tp 5317c4-0-0-2-7 10038.867 126.0 -9958.716 89.148 9.802
execute as 5317c4-0-0-2-7 at @s run particle block{block_state:"minecraft:light_blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-7 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-2-8 10037.984 122.0 -9958.406 -91.308 7.792
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute at @s run playsound block.note_block.harp ambient @s ^-340480 ^1230566 ^ 100000 1.5874

