
#> switch:welcome/journey/world/272
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/270_273
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10034.5,135.6,-9956.9],Rotation:[-122.0f,6.0f],OnGround:0b}
tp 5317c4-0-0-2-0 10037.614 132.121 -9974.802 0.474 -2.091
tp 5317c4-0-0-2-1 10032.379 132.0 -9974.314 -20.533 -4.143
execute as 5317c4-0-0-2-1 at @s run item replace entity @s weapon.mainhand with bow
execute as 5317c4-0-0-2-1 at @s run summon arrow 10032.378898850975 133.5 -9974.31384998295 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},Motion:[0.827d,0.491d,2.842d],crit:1b,damage:0.1d,pickup:0b}
execute as 5317c4-0-0-2-1 at @s run playsound minecraft:entity.arrow.shoot ambient @a[distance=..64] ~ ~ ~ 2 1.2
tp 5317c4-0-0-2-2 10041.448 132.0 -9975.4 8.368 -5.938
tp 5317c4-0-0-2-3 10036.945 134.0 -9958.893 178.771 5.108
execute as 5317c4-0-0-2-3 at @s run data modify entity @s pose set value "standing"
tp 5317c4-0-0-2-4 10040.673 134.0 -9959.009 167.856 9.977
tp 5317c4-0-0-2-5 10028.558 122.091 -9954.374 -231.426 88.811
tp 5317c4-0-0-2-6 10031.763 131.024 -9959.334 -88.335 12.107
tp 5317c4-0-0-2-7 10045.962 126.0 -9958.593 88.398 10.021
execute as 5317c4-0-0-2-7 at @s run particle block{block_state:"minecraft:light_blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-7 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-2-8 10029.638 122.0 -9958.373 -86.942 9.214
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute at @s run playsound block.note_block.harp ambient @s ^-255353 ^1251005 ^ 100000 1.4142

