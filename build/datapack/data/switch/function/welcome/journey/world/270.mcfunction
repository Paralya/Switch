
#> switch:welcome/journey/world/270
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/270_273
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10034.86,135.6,-9957.36],Rotation:[-105.07f,6.64f],OnGround:1b}
tp 5317c4-0-0-2-0 10037.499 132.797 -9974.791 -1.144 -0.948
tp 5317c4-0-0-2-1 10032.267 132.0 -9974.32 -22.544 -4.152
execute as 5317c4-0-0-2-1 at @s run particle block{block_state:"minecraft:white_stained_glass"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-1 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow"]
tp 5317c4-0-0-2-2 10041.045 132.0 -9975.461 11.119 -5.071
tp 5317c4-0-0-2-3 10037.076 134.0 -9958.901 177.358 5.08
tp 5317c4-0-0-2-4 10040.989 134.0 -9958.969 116.328 18.917
execute as 5317c4-0-0-2-4 at @s run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-4 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-2-5 10028.556 124.749 -9954.469 -251.932 90.0
tp 5317c4-0-0-2-6 10031.7 131.252 -9959.369 -87.446 11.612
tp 5317c4-0-0-2-7 10046.634 126.055 -9958.614 88.637 9.999
tp 5317c4-0-0-2-8 10029.078 122.0 -9958.403 -86.875 8.416
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0

