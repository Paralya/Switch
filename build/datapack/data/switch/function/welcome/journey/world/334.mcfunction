
#> switch:welcome/journey/world/334
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/334_335
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10033.84,115.13,-9954.44],Rotation:[-108.97f,3.73f],OnGround:1b}
tp 5317c4-0-0-2-0 10030.506 132.0 -9974.59 -18.037 44.326
tp 5317c4-0-0-2-1 10028.518 132.0 -9974.779 -28.535 40.019
tp 5317c4-0-0-2-2 10040.907 132.0 -9975.605 13.968 44.19
tp 5317c4-0-0-2-3 10036.259 114.0 -9956.935 298.811 12.131
tp 5317c4-0-0-2-4 10038.303 114.0 -9956.125 114.403 12.401
execute as 5317c4-0-0-2-4 at @s run data modify entity @s pose set value "standing"
tp 5317c4-0-0-2-5 10039.824 114.0 -9953.895 -227.866 3.833
execute as 5317c4-0-0-2-5 at @s run data modify entity @s pose set value "crouching"
tp 5317c4-0-0-2-6 10037.742 130.0 -9957.701 59.899 83.426
tp 5317c4-0-0-2-7 10028.726 127.001 -9958.779 91.985 11.59
tp 5317c4-0-0-2-8 10047.519 122.0 -9958.566 -92.99 9.229
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as @s at @s run playsound block.wooden_trapdoor.close ambient @s ~ ~ ~ 0.8 0.9
execute at @s run playsound block.note_block.harp ambient @s ^-42667 ^154206 ^ 100000 1.5874
execute at @s run playsound block.note_block.harp ambient @s ^-380586 ^1375520 ^ 100000 1.5874
execute at @s run playsound block.note_block.harp ambient @s ^316804 ^1007359 ^ 100000 0.5946
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1024000 ^ 100000 0.7937
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.snare ambient @s ^0 ^960000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

