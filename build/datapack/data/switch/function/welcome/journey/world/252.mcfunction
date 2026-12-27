
#> switch:welcome/journey/world/252
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/251_254
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10033.82,134.35,-9976.81],Rotation:[-8.7f,-1.43f],OnGround:0b}
tp 5317c4-0-0-2-0 10035.883 133.177 -9974.637 -6.562 -3.581
tp 5317c4-0-0-2-1 10029.513 132.0 -9974.489 -91.061 8.578
execute as 5317c4-0-0-2-1 at @s run particle block{block_state:"minecraft:white_stained_glass"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-1 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_0"]
tp 5317c4-0-0-2-2 10040.488 133.177 -9975.352 42.349 6.932
tp 5317c4-0-0-2-3 10040.133 134.0 -9958.805 90.896 8.661
execute as 5317c4-0-0-2-3 at @s run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-4 10046.635 134.055 -9959.191 88.452 12.204
tp 5317c4-0-0-2-5 10028.501 137.922 -9956.93 -146.441 15.421
tp 5317c4-0-0-2-6 10026.29 130.0 -9959.673 -87.487 8.172
execute as 5317c4-0-0-2-6 at @s run particle block{block_state:"minecraft:green_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-7 10051.918 126.0 -9958.785 89.339 8.726
execute as 5317c4-0-0-2-7 at @s run particle block{block_state:"minecraft:light_blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-8 10024.029 122.0 -9958.55 -88.858 9.249
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0

