
#> switch:welcome/journey/world/612
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/610_613
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6057.9,121.4,10059.8],Rotation:[-50.0f,3.0f],OnGround:0b}
tp 5317c4-0-0-5-0 6059.374 121.249 10062.85 -78.605 15.51
tp 5317c4-0-0-5-1 6061.431 120.502 10063.151 -92.729 13.701
tp 5317c4-0-0-5-2 6059.323 120.0 10065.147 183.612 5.541
execute as 5317c4-0-0-5-2 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-5-2 at @s run swing @s mainhand whack 6
tp 5317c4-0-0-5-3 6063.05 120.42 10061.655 76.457 2.142
tp 5317c4-0-0-5-4 6049.867 120.0 10050.322 -94.541 8.465
execute as 5317c4-0-0-5-4 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-5 6070.129 120.0 10050.437 91.711 9.276
execute as 5317c4-0-0-5-5 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0

