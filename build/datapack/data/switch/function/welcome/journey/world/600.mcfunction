
#> switch:welcome/journey/world/600
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/598_601
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6057.8,121.56,10059.99],Rotation:[-48.49f,4.63f],OnGround:0b}
tp 5317c4-0-0-5-0 6060.343 120.0 10061.403 11.948 4.522
tp 5317c4-0-0-5-1 6062.111 120.0 10062.423 32.94 5.196
tp 5317c4-0-0-5-2 6059.204 120.3 10066.117 191.703 5.337
tp 5317c4-0-0-5-3 6064.771 120.121 10061.7 83.149 23.722
tp 5317c4-0-0-5-4 6046.559 120.0 10050.477 -93.243 8.161
execute as 5317c4-0-0-5-4 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-5 6073.441 120.0 10050.495 90.773 6.34
execute as 5317c4-0-0-5-5 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute at @s run playsound block.note_block.bass ambient @s ^0 ^960000 ^ 100000 0.8909
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

