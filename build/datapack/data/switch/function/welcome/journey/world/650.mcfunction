
#> switch:welcome/journey/world/650
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/648_651
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6059.65,121.2,10054.13],Rotation:[-7.06f,-4.49f],OnGround:1b}
tp 5317c4-0-0-5-0 6058.398 120.048 10057.395 -173.044 11.511
tp 5317c4-0-0-5-1 6060.937 120.0 10059.38 -239.016 -5.298
execute as 5317c4-0-0-5-1 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as 5317c4-0-0-5-1 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-2 6058.063 120.42 10059.3 201.54 8.914
tp 5317c4-0-0-5-3 6061.968 120.0 10060.127 117.474 -2.319
execute as 5317c4-0-0-5-3 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-4 6057.634 120.0 10050.468 -3.781 1.489
execute as 5317c4-0-0-5-4 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-5-5 6062.116 120.0 10050.435 -4.696 3.432

