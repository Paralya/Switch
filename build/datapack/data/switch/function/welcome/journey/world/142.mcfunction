
#> switch:welcome/journey/world/142
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/139_142
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2035.37,78.65,-5934.45],Rotation:[235.51f,10.22f],OnGround:1b}
tp 5317c4-0-0-1-0 2037.084 76.495 -5936.321 -87.07 39.662
execute as 5317c4-0-0-1-0 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} 2039.5 75.5 -5936.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-0 at @s run execute positioned 2039.0 75.0 -5937.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-0 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2039.5 75.5 -5936.5 4 0.8
tp 5317c4-0-0-1-1 2041.567 76.0 -5936.858 -272.191 7.721
tp 5317c4-0-0-1-2 2046.105 76.0 -5949.283 -146.399 32.562
tp 5317c4-0-0-1-3 2048.302 77.177 -5952.402 38.542 11.807
tp 5317c4-0-0-1-4 2043.203 77.177 -5964.91 114.345 25.827
tp 5317c4-0-0-1-5 2038.474 76.0 -5965.688 -68.287 -4.071
execute as 5317c4-0-0-1-5 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute at @s run playsound block.note_block.harp ambient @s ^271807 ^1132643 ^ 100000 0.6674
execute at @s run playsound block.note_block.snare ambient @s ^0 ^960000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

