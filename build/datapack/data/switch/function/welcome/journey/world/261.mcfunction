
#> switch:welcome/journey/world/261
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/259_261
#

tp 5317c4-0-0-2-0 10036.836 132.0 -9974.7 -8.759 -4.878
execute as 5317c4-0-0-2-0 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_0"]
tp 5317c4-0-0-2-1 10031.264 132.797 -9974.491 -35.468 -1.042
tp 5317c4-0-0-2-2 10040.222 132.0 -9975.431 37.501 4.131
tp 5317c4-0-0-2-3 10037.933 134.0 -9958.942 162.233 7.085
tp 5317c4-0-0-2-4 10043.661 135.001 -9959.042 86.728 11.529
tp 5317c4-0-0-2-5 10028.54 133.937 -9955.206 -173.392 8.33
tp 5317c4-0-0-2-6 10029.06 130.432 -9959.552 -86.913 10.598
tp 5317c4-0-0-2-7 10049.21 126.42 -9958.71 87.364 10.429
tp 5317c4-0-0-2-8 10026.554 122.0 -9958.488 -88.393 8.803
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute at @s run playsound block.note_block.harp ambient @s ^-89598 ^438949 ^ 100000 1.4142
execute at @s run playsound block.note_block.harp ambient @s ^-119676 ^1190801 ^ 100000 1.1892
execute at @s run playsound block.note_block.harp ambient @s ^232966 ^1141265 ^ 100000 0.7071
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1139200 ^ 100000 0.5946
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

