
#> switch:welcome/journey/world/642
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/640_643
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6059.08,121.2,10056.13],Rotation:[-17.26f,-2.6f],OnGround:1b}
tp 5317c4-0-0-5-0 6059.072 120.33 10059.845 -60.098 11.073
tp 5317c4-0-0-5-1 6061.755 120.0 10061.164 -253.353 12.393
tp 5317c4-0-0-5-2 6058.408 120.797 10061.527 222.717 46.207
tp 5317c4-0-0-5-3 6064.119 120.0 10060.751 83.272 5.981
execute as 5317c4-0-0-5-3 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-4 6057.247 120.0 10050.245 -63.161 7.388
tp 5317c4-0-0-5-5 6062.48 120.0 10050.354 57.15 9.258
execute at @s run playsound block.note_block.harp ambient @s ^-26664 ^157763 ^ 100000 1.3348
execute at @s run playsound block.note_block.harp ambient @s ^-380586 ^1375520 ^ 100000 1.5874
execute at @s run playsound block.note_block.harp ambient @s ^160015 ^452543 ^ 100000 0.5612
execute at @s run playsound block.note_block.harp ambient @s ^64000 ^475714 ^ 100000 0.7937
execute at @s run playsound block.note_block.harp ambient @s ^15992 ^479734 ^ 100000 0.9439
execute at @s run playsound block.note_block.bass ambient @s ^0 ^960000 ^ 100000 0.8909
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.snare ambient @s ^0 ^960000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

