
#> switch:welcome/journey/world/274
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/274_277
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10034.36,135.6,-9956.67],Rotation:[-129.7f,5.31f],OnGround:1b}
tp 5317c4-0-0-2-0 10037.701 132.0 -9974.812 1.526 -3.845
execute as 5317c4-0-0-2-0 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_1"]
tp 5317c4-0-0-2-1 10032.657 132.0 -9974.399 -18.863 -4.249
tp 5317c4-0-0-2-2 10041.865 132.0 -9975.322 13.205 -5.334
tp 5317c4-0-0-2-3 10037.171 134.0 -9958.892 179.793 7.048
execute as 5317c4-0-0-2-3 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-2-4 10040.826 134.0 -9959.054 172.634 8.764
tp 5317c4-0-0-2-5 10028.56 119.227 -9954.295 -191.077 87.505
tp 5317c4-0-0-2-6 10031.912 130.495 -9959.301 -87.497 12.083
tp 5317c4-0-0-2-7 10045.311 126.0 -9958.578 89.612 10.577
execute as 5317c4-0-0-2-7 at @s run particle block{block_state:"minecraft:light_blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-8 10030.199 122.0 -9958.347 -87.935 9.198
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0

