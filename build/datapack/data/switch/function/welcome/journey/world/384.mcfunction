
#> switch:welcome/journey/world/384
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/382_385
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2073.74,123.99,2080.1],Rotation:[-85.59f,-15.86f],OnGround:0b}
tp 5317c4-0-0-3-0 2082.713 123.0 2080.981 -96.594 8.893
execute as 5317c4-0-0-3-0 at @s run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-3-0 at @s run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-3-1 2081.431 124.177 2079.562 -91.84 8.473
tp 5317c4-0-0-3-2 2081.951 123.42 2081.439 -92.497 -0.683
tp 5317c4-0-0-3-3 2079.856 123.0 2080.875 -114.661 -12.396
tp 5317c4-0-0-3-4 2075.888 122.5 2080.889 -245.488 9.969
execute as 5317c4-0-0-3-4 at @s run item replace entity @s armor.head with stone[item_model="switch:welcome/horns_1"]

