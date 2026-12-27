
#> switch:welcome/journey/world/298
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/297_299
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10033.31,135.19,-9955.26],Rotation:[-99.82f,7.76f],OnGround:1b}
tp 5317c4-0-0-2-0 10035.384 132.797 -9974.779 -4.913 -3.37
tp 5317c4-0-0-2-1 10032.936 132.0 -9974.436 -20.644 -6.389
tp 5317c4-0-0-2-2 10042.396 133.177 -9975.228 17.038 -3.501
tp 5317c4-0-0-2-3 10036.561 133.541 -9954.454 165.875 8.255
tp 5317c4-0-0-2-4 10037.427 135.166 -9959.414 87.101 12.41
tp 5317c4-0-0-2-5 10031.938 114.0 -9954.485 -86.742 8.742
execute as 5317c4-0-0-2-5 at @s run particle block{block_state:"minecraft:orange_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-5 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-2-6 10037.845 130.0 -9958.808 -64.757 -8.33
tp 5317c4-0-0-2-7 10039.088 126.495 -9958.71 91.485 10.622
tp 5317c4-0-0-2-8 10037.423 122.0 -9958.389 -92.186 7.798
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0

