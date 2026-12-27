
#> switch:welcome/journey/world/232
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/232_235
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10055.4,145.94,-9990.94],Rotation:[36.72f,13.92f],OnGround:0b}
tp 5317c4-0-0-2-0 10034.611 132.0 -9974.873 -40.762 -3.469
execute as 5317c4-0-0-2-0 at @s run playsound minecraft:block.glass.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as 5317c4-0-0-2-0 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow_0"]
tp 5317c4-0-0-2-1 10027.822 132.0 -9975.117 17.004 -17.906
tp 5317c4-0-0-2-2 10042.699 132.0 -9974.869 -32.727 -4.471
tp 5317c4-0-0-2-3 10046.212 134.0 -9958.941 86.785 9.328
execute as 5317c4-0-0-2-3 at @s run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-4 10052.441 134.0 -9959.398 88.854 8.722
execute as 5317c4-0-0-2-4 at @s run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-5 10023.689 138.0 -9959.055 -91.007 7.825
execute as 5317c4-0-0-2-5 at @s run particle block{block_state:"minecraft:orange_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-6 10023.6 130.0 -9959.0 -164.197 -4.56
tp 5317c4-0-0-2-7 10053.0 126.0 -9958.8 90.262 6.759
tp 5317c4-0-0-2-8 10021.0 122.0 -9958.6 -88.269 8.216

