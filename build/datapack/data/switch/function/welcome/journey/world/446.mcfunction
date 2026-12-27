
#> switch:welcome/journey/world/446
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/446_447
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2077.33,124.57,2083.51],Rotation:[-145.73f,-2.0f],OnGround:1b}
tp 5317c4-0-0-3-0 2088.97 123.5 2080.02 -259.814 9.0
tp 5317c4-0-0-3-1 2085.7 123.5 2079.495 -80.982 8.593
tp 5317c4-0-0-3-2 2084.927 123.5 2081.331 -167.657 5.17
tp 5317c4-0-0-3-3 2080.079 123.0 2080.863 -238.778 33.607
tp 5317c4-0-0-3-4 2078.838 122.5 2080.15 16.599 -12.257
execute as @s at @s run playsound block.wooden_trapdoor.close ambient @s ~ ~ ~ 0.8 0.9
execute at @s run playsound block.note_block.harp ambient @s ^192000 ^439927 ^ 100000 0.5
execute at @s run playsound block.note_block.bass ambient @s ^0 ^960000 ^ 100000 1.0
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

