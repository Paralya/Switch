
#> switch:welcome/journey/world/418
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/416_419
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2074.35,124.2,2082.35],Rotation:[-118.0f,-11.0f],OnGround:1b}
tp 5317c4-0-0-3-0 2088.97 123.5 2080.02 -145.608 -10.973
tp 5317c4-0-0-3-2 2084.927 123.5 2081.331 -165.007 5.282
tp 5317c4-0-0-3-3 2080.079 123.0 2080.863 -104.259 0.258
tp 5317c4-0-0-3-4 2075.984 122.5 2080.801 -87.395 0.409
execute as 5317c4-0-0-3-4 at @s run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
kill 5317c4-0-0-3-5
execute as @s at @s run playsound block.grindstone.use ambient @s ~ ~ ~ 1 1.7
execute at @s run playsound block.note_block.harp ambient @s ^160015 ^452543 ^ 100000 0.5612
execute at @s run playsound block.note_block.harp ambient @s ^112008 ^466748 ^ 100000 0.6674
execute at @s run playsound block.note_block.harp ambient @s ^64000 ^475714 ^ 100000 0.7937
execute at @s run playsound block.note_block.bass ambient @s ^0 ^960000 ^ 100000 0.8909
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1
execute at @s run playsound block.note_block.snare ambient @s ^0 ^1312000 ^ 100000 1

