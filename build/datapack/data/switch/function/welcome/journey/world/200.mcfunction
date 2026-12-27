
#> switch:welcome/journey/world/200
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/200_203
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2046.8,77.3,-5930.3],Rotation:[180.0f,28.0f],OnGround:0b}
tp 5317c4-0-0-1-0 2045.422 76.0 -5937.237 -45.125 38.362
tp 5317c4-0-0-1-1 2047.902 69.729 -5934.476 -432.262 -10.964
execute as 5317c4-0-0-1-1 at @s run particle lava ~ 69.9 ~ 0.3 0.1 0.3 0 24 force @a[distance=..64]
execute as 5317c4-0-0-1-1 at @s run particle large_smoke ~ 69.9 ~ 0.3 0.3 0.3 0.03 12 force @a[distance=..64]
execute as 5317c4-0-0-1-1 at @s run playsound minecraft:entity.player.hurt_on_fire ambient @a[distance=..64] ~ ~ ~ 2
execute as 5317c4-0-0-1-1 at @s run playsound minecraft:entity.generic.burn ambient @a[distance=..64] ~ ~ ~ 1 2
tp 5317c4-0-0-1-2 2054.51 76.753 -5953.506 -81.764 9.518
tp 5317c4-0-0-1-3 2057.908 77.177 -5952.735 88.371 36.396
tp 5317c4-0-0-1-4 2043.066 76.121 -5967.929 77.615 38.057
tp 5317c4-0-0-1-5 2042.065 77.252 -5968.669 -97.869 -17.295

