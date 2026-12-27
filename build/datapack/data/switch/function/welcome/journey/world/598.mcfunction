
#> switch:welcome/journey/world/598
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/598_601
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6057.8,121.6,10060.0],Rotation:[-48.0f,5.0f],OnGround:1b}
tp 5317c4-0-0-5-0 6060.153 120.0 10061.14 11.277 4.111
execute as 5317c4-0-0-5-0 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-5-1 6062.176 120.0 10062.227 29.868 4.55
tp 5317c4-0-0-5-2 6059.127 120.0 10066.327 191.186 4.941
execute as 5317c4-0-0-5-2 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-3 6065.35 120.797 10061.62 84.526 25.193
tp 5317c4-0-0-5-4 6046.127 120.0 10050.496 -91.694 5.143
execute as 5317c4-0-0-5-4 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-5 6073.873 120.0 10050.499 90.407 4.151
execute as 5317c4-0-0-5-5 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0

