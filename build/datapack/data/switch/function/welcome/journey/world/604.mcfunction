
#> switch:welcome/journey/world/604
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/602_605
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6057.82,121.5,10059.95],Rotation:[-49.29f,4.04f],OnGround:0b}
tp 5317c4-0-0-5-0 6060.434 120.0 10062.018 15.977 2.768
tp 5317c4-0-0-5-1 6061.962 120.0 10061.8 34.855 2.607
execute as 5317c4-0-0-5-1 at @s run damage @s 1
execute as 5317c4-0-0-5-1 at @s run particle block{block_state:"redstone_wire"} ~ ~1 ~ 0.35 0.5 0.35 0 100 force @a[distance=..64]
execute as 5317c4-0-0-5-1 at @s run playsound minecraft:entity.player.hurt ambient @a[distance=..64] ~ ~ ~ 1
tp 5317c4-0-0-5-2 6059.378 120.673 10066.156 195.161 12.823
tp 5317c4-0-0-5-3 6063.527 120.0 10061.639 76.743 18.164
execute as 5317c4-0-0-5-3 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as 5317c4-0-0-5-3 at @s run swing @s mainhand whack 6
tp 5317c4-0-0-5-4 6047.63 120.0 10050.425 -92.429 9.388
execute as 5317c4-0-0-5-4 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-5 6072.368 120.0 10050.48 90.514 8.48
execute as 5317c4-0-0-5-5 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute at @s run playsound block.note_block.harp ambient @s ^-119466 ^431777 ^ 100000 1.5874
execute at @s run playsound block.note_block.harp ambient @s ^-438809 ^1113453 ^ 100000 1.8877
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

