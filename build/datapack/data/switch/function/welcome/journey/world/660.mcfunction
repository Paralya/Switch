
#> switch:welcome/journey/world/660
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/658_660
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6059.8,121.42,10049.21],Rotation:[-0.86f,-2.13f],OnGround:0b}
tp 5317c4-0-0-5-0 6058.893 121.024 10054.079 -164.069 28.158
tp 5317c4-0-0-5-1 6059.895 121.252 10056.651 -221.118 4.759
tp 5317c4-0-0-5-2 6058.166 121.0 10058.193 187.692 18.277
execute as 5317c4-0-0-5-2 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-3 6060.649 121.024 10057.299 138.351 10.6
tp 5317c4-0-0-5-4 6058.068 120.0 10050.476 -1.418 -4.62
execute as 5317c4-0-0-5-4 at @s run item replace entity @s weapon.mainhand with bow
execute as 5317c4-0-0-5-4 at @s run summon arrow 6058.068247720627 121.5 10050.475996197814 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},Motion:[0.078d,0.329d,2.981d],crit:1b,damage:0.1d,pickup:0b}
execute as 5317c4-0-0-5-4 at @s run playsound minecraft:entity.arrow.shoot ambient @a[distance=..64] ~ ~ ~ 0.6
tp 5317c4-0-0-5-5 6061.685 120.0 10050.433 5.264 -4.135
execute as 5317c4-0-0-5-5 at @s run item replace entity @s weapon.mainhand with bow
execute as 5317c4-0-0-5-5 at @s run summon arrow 6061.685098823179 121.5 10050.43315077981 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},Motion:[-0.550d,0.120d,2.947d],crit:1b,damage:0.1d,pickup:0b}
execute as 5317c4-0-0-5-5 at @s run playsound minecraft:entity.arrow.shoot ambient @a[distance=..64] ~ ~ ~ 0.6
execute at @s run playsound block.note_block.harp ambient @s ^-44798 ^445755 ^ 100000 1.1892
execute at @s run playsound block.note_block.harp ambient @s ^-239353 ^1172621 ^ 100000 1.4142
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

