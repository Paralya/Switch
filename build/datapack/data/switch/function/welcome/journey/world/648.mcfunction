
#> switch:welcome/journey/world/648
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/648_651
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6059.5,121.2,10054.7],Rotation:[-9.11f,-3.99f],OnGround:0b}
tp 5317c4-0-0-5-0 6058.487 120.583 10057.975 -175.259 11.441
tp 5317c4-0-0-5-1 6061.115 120.0 10059.914 -246.007 2.266
execute as 5317c4-0-0-5-1 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-2 6058.194 120.0 10059.601 207.454 24.689
execute as 5317c4-0-0-5-2 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-3 6062.316 120.0 10060.615 106.708 -1.022
execute as 5317c4-0-0-5-3 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-5-3 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-5-4 6057.542 120.0 10050.41 -5.445 0.053
tp 5317c4-0-0-5-5 6062.202 120.0 10050.425 -6.518 3.25

