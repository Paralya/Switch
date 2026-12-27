
#> switch:welcome/journey/world/462
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/460_463
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10025.85,151.08,-11950.91],Rotation:[-89.78f,15.64f],OnGround:1b}
tp 5317c4-0-0-4-0 10050.485 141.0 -11946.403 -1.22 79.822
execute as 5317c4-0-0-4-0 at @s run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-4-1 10042.299 141.0 -11954.385 -42.682 2.959
tp 5317c4-0-0-4-2 10044.355 141.0 -11945.506 88.906 79.074
execute as 5317c4-0-0-4-2 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-4-2 at @s run summon block_display 10044.0 140.0 -11946.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:coal_ore"}
tp 5317c4-0-0-4-3 10058.5 143.177 -11954.5 88.452 86.866
tp 5317c4-0-0-4-4 10050.51 141.0 -11956.705 178.971 79.572
tp 5317c4-0-0-4-5 10056.587 141.0 -11945.494 -90.169 79.854

