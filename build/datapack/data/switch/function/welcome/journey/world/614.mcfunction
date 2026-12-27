
#> switch:welcome/journey/world/614
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/614_616
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6057.92,121.38,10059.76],Rotation:[-49.94f,2.69f],OnGround:1b}
tp 5317c4-0-0-5-0 6059.207 121.177 10063.11 -28.13 21.055
tp 5317c4-0-0-5-1 6061.408 120.0 10063.479 -115.178 21.047
execute as 5317c4-0-0-5-1 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-5-2 6058.985 120.33 10065.194 183.119 -7.61
tp 5317c4-0-0-5-3 6062.496 121.001 10061.687 74.323 1.584
tp 5317c4-0-0-5-4 6050.427 120.0 10050.278 -94.844 8.358
execute as 5317c4-0-0-5-4 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-5 6069.568 120.0 10050.424 91.185 8.716
execute as 5317c4-0-0-5-5 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute at @s run playsound block.note_block.harp ambient @s ^-31999 ^156768 ^ 100000 1.4142
execute at @s run playsound block.note_block.harp ambient @s ^-523285 ^1327807 ^ 100000 1.8877
execute at @s run playsound block.note_block.harp ambient @s ^192002 ^610520 ^ 100000 0.5946
execute at @s run playsound block.note_block.harp ambient @s ^128004 ^627069 ^ 100000 0.7071
execute at @s run playsound block.note_block.harp ambient @s ^21323 ^639645 ^ 100000 0.9439
execute at @s run playsound block.note_block.bass ambient @s ^0 ^960000 ^ 100000 0.9439
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.snare ambient @s ^0 ^960000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

