
#> switch:welcome/journey/world/263
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/262_265
#

tp 5317c4-0-0-2-0 10037.041 132.753 -9974.731 -5.269 -4.581
tp 5317c4-0-0-2-1 10031.534 132.121 -9974.481 -26.401 -0.852
tp 5317c4-0-0-2-2 10040.331 132.0 -9975.447 36.564 4.529
execute as 5317c4-0-0-2-2 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow"]
tp 5317c4-0-0-2-3 10037.866 134.0 -9958.957 166.649 7.698
tp 5317c4-0-0-2-4 10043.084 135.2 -9959.005 87.48 16.391
tp 5317c4-0-0-2-5 10028.545 132.312 -9954.985 -172.895 4.8
tp 5317c4-0-0-2-6 10029.629 130.0 -9959.524 -86.514 9.65
execute as 5317c4-0-0-2-6 at @s run particle block{block_state:"minecraft:green_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-6 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-2-7 10048.635 127.001 -9958.686 88.451 11.201
tp 5317c4-0-0-2-8 10027.115 122.0 -9958.474 -88.591 7.936
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0

