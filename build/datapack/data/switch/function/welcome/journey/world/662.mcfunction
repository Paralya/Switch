
#> switch:welcome/journey/world/662
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/661_663
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6059.8,121.53,10048.17],Rotation:[-0.23f,-0.84f],OnGround:1b}
tp 5317c4-0-0-5-0 6059.028 120.495 10053.496 -166.132 28.754
tp 5317c4-0-0-5-1 6059.763 121.024 10056.136 -209.122 10.312
tp 5317c4-0-0-5-2 6058.255 121.0 10057.58 189.077 3.716
execute as 5317c4-0-0-5-2 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-5-2 at @s run damage @s 1
execute as 5317c4-0-0-5-2 at @s run particle block{block_state:"redstone_wire"} ~ ~1 ~ 0.35 0.5 0.35 0 100 force @a[distance=..64]
execute as 5317c4-0-0-5-2 at @s run playsound minecraft:entity.arrow.hit ambient @a[distance=..64] ~ ~ ~ 1
tp 5317c4-0-0-5-3 6060.505 120.495 10056.759 145.211 7.555
execute as 5317c4-0-0-5-3 at @s run damage @s 1
execute as 5317c4-0-0-5-3 at @s run particle block{block_state:"redstone_wire"} ~ ~1 ~ 0.35 0.5 0.35 0 100 force @a[distance=..64]
execute as 5317c4-0-0-5-3 at @s run playsound minecraft:entity.arrow.hit ambient @a[distance=..64] ~ ~ ~ 1
tp 5317c4-0-0-5-4 6058.155 120.0 10050.474 -1.275 -4.402
tp 5317c4-0-0-5-5 6061.599 120.0 10050.425 7.202 -4.046

