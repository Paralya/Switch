
#> switch:welcome/journey/world/295
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/293_296
#

tp 5317c4-0-0-2-0 10035.884 133.252 -9974.805 -3.782 -4.335
tp 5317c4-0-0-2-1 10033.377 132.0 -9974.608 -22.061 -5.396
execute as 5317c4-0-0-2-1 at @s run item replace entity @s weapon.mainhand with bow
execute as 5317c4-0-0-2-1 at @s run summon arrow 10033.376561805631 133.5 -9974.608281029476 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},Motion:[0.655d,0.587d,2.868d],crit:1b,damage:0.1d,pickup:0b}
execute as 5317c4-0-0-2-1 at @s run playsound minecraft:entity.arrow.shoot ambient @a[distance=..64] ~ ~ ~ 2 1.2
tp 5317c4-0-0-2-2 10042.485 133.166 -9975.199 18.529 -5.711
tp 5317c4-0-0-2-3 10036.642 134.615 -9956.077 89.547 12.79
tp 5317c4-0-0-2-4 10038.286 134.42 -9959.458 86.708 8.78
tp 5317c4-0-0-2-5 10031.205 114.0 -9954.493 -87.287 8.718
execute as 5317c4-0-0-2-5 at @s run particle block{block_state:"minecraft:orange_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-6 10037.36 130.0 -9959.015 -86.554 9.358
execute as 5317c4-0-0-2-6 at @s run particle block{block_state:"minecraft:green_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-7 10039.28 127.177 -9958.701 93.135 10.601
tp 5317c4-0-0-2-8 10036.581 122.0 -9958.364 -91.455 8.356
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0

