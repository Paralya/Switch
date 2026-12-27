
#> switch:welcome/journey/world/332
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/331_333
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10033.78,115.14,-9954.43],Rotation:[-109.46f,3.92f],OnGround:0b}
tp 5317c4-0-0-2-0 10030.506 132.0 -9974.59 -17.607 44.096
tp 5317c4-0-0-2-1 10028.518 132.0 -9974.779 -27.809 38.837
tp 5317c4-0-0-2-2 10040.991 132.0 -9975.585 13.764 43.953
tp 5317c4-0-0-2-3 10036.258 114.0 -9956.859 311.954 9.144
tp 5317c4-0-0-2-4 10038.331 114.0 -9955.938 118.131 14.291
execute as 5317c4-0-0-2-4 at @s run data modify entity @s pose set value "crouching"
tp 5317c4-0-0-2-5 10039.689 114.0 -9953.905 -227.825 1.513
execute as 5317c4-0-0-2-5 at @s run data modify entity @s pose set value "standing"
tp 5317c4-0-0-2-6 10037.781 130.0 -9957.701 56.9 82.795
tp 5317c4-0-0-2-7 10029.301 126.42 -9958.752 92.885 10.449
tp 5317c4-0-0-2-8 10046.959 122.0 -9958.533 -93.305 9.874
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as @s at @s run playsound block.wooden_trapdoor.close ambient @s ~ ~ ~ 0.8 1.2

