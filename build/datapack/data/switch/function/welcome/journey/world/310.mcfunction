
#> switch:welcome/journey/world/310
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/308_311
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10032.53,126.0,-9955.13],Rotation:[-102.34f,11.0f],OnGround:1b}
tp 5317c4-0-0-2-0 10032.808 132.0 -9974.528 -7.908 11.516
tp 5317c4-0-0-2-1 10030.554 132.0 -9974.393 -19.949 -5.389
tp 5317c4-0-0-2-2 10041.915 132.0 -9975.361 13.976 11.074
tp 5317c4-0-0-2-3 10036.26 123.319 -9954.013 182.718 69.503
tp 5317c4-0-0-2-4 10038.304 131.958 -9953.568 160.128 7.742
tp 5317c4-0-0-2-5 10035.111 114.0 -9954.304 -82.097 7.617
execute as 5317c4-0-0-2-5 at @s run particle block{block_state:"minecraft:orange_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-6 10037.743 130.0 -9958.007 18.304 11.405
tp 5317c4-0-0-2-7 10035.954 126.753 -9958.654 89.792 7.932
tp 5317c4-0-0-2-8 10040.789 122.0 -9958.462 -91.191 9.032
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute at @s run playsound block.note_block.harp ambient @s ^-199446 ^1180064 ^ 100000 1.3348
execute at @s run playsound block.note_block.harp ambient @s ^-389973 ^1409445 ^ 100000 1.5874
execute at @s run playsound block.note_block.harp ambient @s ^232966 ^1141265 ^ 100000 0.7071
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

