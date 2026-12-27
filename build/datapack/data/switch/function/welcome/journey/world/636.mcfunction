
#> switch:welcome/journey/world/636
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/636_639
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6058.71,121.2,10057.24],Rotation:[-30.24f,-1.4f],OnGround:0b}
tp 5317c4-0-0-5-0 6059.575 120.0 10061.526 -76.542 11.604
tp 5317c4-0-0-5-1 6061.521 120.0 10062.394 -258.213 11.945
tp 5317c4-0-0-5-2 6058.471 121.001 10063.178 190.852 22.4
tp 5317c4-0-0-5-3 6064.759 120.0 10060.296 61.214 8.942
execute as 5317c4-0-0-5-3 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-5-4 6056.597 120.0 10050.221 -88.872 9.141
execute as 5317c4-0-0-5-4 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-5 6063.395 120.0 10050.338 90.135 9.595
execute as 5317c4-0-0-5-5 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute at @s run playsound block.note_block.harp ambient @s ^-255353 ^1251005 ^ 100000 1.4142

