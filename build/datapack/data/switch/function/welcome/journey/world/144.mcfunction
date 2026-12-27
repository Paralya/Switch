
#> switch:welcome/journey/world/144
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/143_146
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2035.79,78.78,-5934.31],Rotation:[233.4f,13.78f],OnGround:0b}
tp 5317c4-0-0-1-0 2037.662 76.0 -5936.195 -88.495 40.861
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-0 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-1-1 2041.899 76.0 -5936.875 -275.671 21.867
execute as 5317c4-0-0-1-1 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-1 at @s run particle block{block_state:"minecraft:snow_block"} 2037.5 75.5 -5936.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-1 at @s run execute positioned 2037.0 75.0 -5937.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-1 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2037.5 75.5 -5936.5 4 0.8
tp 5317c4-0-0-1-2 2046.159 76.0 -5949.251 -148.446 -4.521
tp 5317c4-0-0-1-3 2048.609 76.797 -5952.374 37.986 21.185
tp 5317c4-0-0-1-4 2042.911 76.797 -5965.18 109.016 39.791
execute as 5317c4-0-0-1-4 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-4 at @s run particle block{block_state:"minecraft:snow_block"} 2040.5 75.5 -5966.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-4 at @s run summon block_display 2040.0 76.0 -5967.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-5 2038.072 76.0 -5965.521 -71.349 -7.406

