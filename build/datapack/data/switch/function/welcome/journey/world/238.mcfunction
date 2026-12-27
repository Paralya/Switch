
#> switch:welcome/journey/world/238
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/236_239
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10047.69,141.28,-9985.14],Rotation:[27.98f,9.14f],OnGround:1b}
tp 5317c4-0-0-2-0 10035.16 132.0 -9974.822 -35.413 -4.243
tp 5317c4-0-0-2-1 10028.071 132.0 -9975.049 12.265 -17.979
tp 5317c4-0-0-2-2 10042.392 132.0 -9974.871 -31.671 -4.453
execute as 5317c4-0-0-2-2 at @s run item replace entity @s weapon.mainhand with bow
execute as 5317c4-0-0-2-2 at @s run summon arrow 10042.391524134882 133.5 -9974.870663928827 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},Motion:[0.625d,0.505d,2.890d],crit:1b,damage:0.1d,pickup:0b}
execute as 5317c4-0-0-2-2 at @s run playsound minecraft:entity.arrow.shoot ambient @a[distance=..64] ~ ~ ~ 2 1.2
tp 5317c4-0-0-2-3 10044.331 134.42 -9958.869 88.568 9.879
tp 5317c4-0-0-2-4 10050.811 134.0 -9959.35 87.487 8.654
execute as 5317c4-0-0-2-4 at @s run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-5 10025.371 138.0 -9959.073 -90.325 7.518
execute as 5317c4-0-0-2-5 at @s run particle block{block_state:"minecraft:orange_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-6 10023.6 130.0 -9959.0 -164.517 -4.844
tp 5317c4-0-0-2-7 10053.0 126.0 -9958.8 89.958 6.692
tp 5317c4-0-0-2-8 10021.0 122.0 -9958.6 -87.169 8.111

