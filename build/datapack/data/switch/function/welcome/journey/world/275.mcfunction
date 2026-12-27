
#> switch:welcome/journey/world/275
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/274_277
#

tp 5317c4-0-0-2-0 10037.698 132.0 -9974.816 2.021 -4.267
tp 5317c4-0-0-2-1 10032.837 132.0 -9974.457 -17.956 -4.363
execute as 5317c4-0-0-2-1 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_0"]
tp 5317c4-0-0-2-2 10041.998 132.42 -9975.294 14.601 -5.2
tp 5317c4-0-0-2-3 10037.347 134.0 -9958.893 179.618 7.811
tp 5317c4-0-0-2-4 10040.988 134.0 -9959.075 174.91 8.491
tp 5317c4-0-0-2-5 10028.561 117.721 -9954.261 -187.336 87.437
tp 5317c4-0-0-2-6 10032.015 130.121 -9959.286 -87.632 11.932
tp 5317c4-0-0-2-7 10045.014 126.0 -9958.574 89.848 10.782
execute as 5317c4-0-0-2-7 at @s run particle block{block_state:"minecraft:light_blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-8 10030.679 122.42 -9958.335 -89.081 9.354
execute at @s run playsound block.note_block.harp ambient @s ^232966 ^1141265 ^ 100000 0.7071
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

