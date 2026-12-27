
#> switch:welcome/journey/world/168
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/166_168
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2042.4,78.8,-5932.4],Rotation:[184.0f,13.0f],OnGround:0b}
tp 5317c4-0-0-1-0 2041.98 77.166 -5936.863 -48.129 40.335
execute as 5317c4-0-0-1-0 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} 2044.5 75.5 -5934.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-0 at @s run execute positioned 2044.0 75.0 -5935.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-0 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2044.5 75.5 -5934.5 4 0.8
tp 5317c4-0-0-1-1 2043.886 76.42 -5935.315 -223.382 21.953
execute as 5317c4-0-0-1-1 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-1 at @s run particle block{block_state:"minecraft:snow_block"} 2040.5 75.5 -5938.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-1 at @s run execute positioned 2040.0 75.0 -5939.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-1 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2040.5 75.5 -5938.5 4 0.8
tp 5317c4-0-0-1-2 2049.348 76.42 -5951.908 -130.424 22.629
tp 5317c4-0-0-1-3 2053.471 77.252 -5952.333 63.0 18.127
tp 5317c4-0-0-1-4 2038.244 76.0 -5967.008 97.146 18.51
tp 5317c4-0-0-1-5 2035.506 76.0 -5967.935 -72.437 11.103
execute as 5317c4-0-0-1-5 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3

