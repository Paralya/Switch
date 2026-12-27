
#> switch:welcome/journey/world/244
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/243_246
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10038.68,136.78,-9979.97],Rotation:[7.18f,3.06f],OnGround:0b}
tp 5317c4-0-0-2-0 10035.523 132.0 -9974.743 -29.174 -7.777
tp 5317c4-0-0-2-1 10028.117 132.0 -9975.038 6.889 -18.252
execute as 5317c4-0-0-2-1 at @s run item replace entity @s weapon.mainhand with bow
execute as 5317c4-0-0-2-1 at @s run summon arrow 10028.11745429515 133.5 -9975.03831754398 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},Motion:[0.059d,1.066d,2.804d],crit:1b,damage:0.1d,pickup:0b}
execute as 5317c4-0-0-2-1 at @s run playsound minecraft:entity.arrow.shoot ambient @a[distance=..64] ~ ~ ~ 2 1.2
tp 5317c4-0-0-2-2 10041.293 132.0 -9975.15 -29.843 -4.385
execute as 5317c4-0-0-2-2 at @s run playsound minecraft:block.glass.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-2-3 10042.61 134.966 -9958.825 88.964 13.88
tp 5317c4-0-0-2-4 10048.923 134.753 -9959.278 87.113 9.802
tp 5317c4-0-0-2-5 10027.054 138.0 -9959.044 -87.29 8.123
execute as 5317c4-0-0-2-5 at @s run particle block{block_state:"minecraft:orange_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-6 10024.127 130.0 -9959.544 -100.521 7.235
execute as 5317c4-0-0-2-6 at @s run particle block{block_state:"minecraft:green_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-7 10053.0 126.0 -9958.8 90.452 8.236
tp 5317c4-0-0-2-8 10021.814 122.0 -9958.567 -88.165 8.445
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0

