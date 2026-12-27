
#> switch:welcome/journey/world/265
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/262_265
#

tp 5317c4-0-0-2-0 10037.183 133.166 -9974.751 -3.553 -2.882
tp 5317c4-0-0-2-1 10031.811 132.0 -9974.454 -25.413 -2.157
execute as 5317c4-0-0-2-1 at @s run particle block{block_state:"minecraft:white_stained_glass"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-1 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_1"]
tp 5317c4-0-0-2-2 10040.449 132.0 -9975.465 35.712 5.947
tp 5317c4-0-0-2-3 10037.846 134.0 -9958.962 174.213 7.118
tp 5317c4-0-0-2-4 10042.509 134.966 -9958.971 88.405 19.719
tp 5317c4-0-0-2-5 10028.549 130.44 -9954.801 -189.483 18.332
tp 5317c4-0-0-2-6 10030.553 130.42 -9959.468 -86.15 8.717
tp 5317c4-0-0-2-7 10048.062 127.2 -9958.663 88.885 11.363
tp 5317c4-0-0-2-8 10027.676 122.0 -9958.459 -88.352 7.171
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-8 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3

