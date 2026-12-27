
#> switch:welcome/journey/world/466
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/464_466
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10029.32,149.73,-11950.71],Rotation:[-88.43f,14.43f],OnGround:1b}
tp 5317c4-0-0-4-0 10050.468 141.0 -11947.12 -1.241 79.502
execute as 5317c4-0-0-4-0 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-4-0 at @s run summon block_display 10050.0 140.0 -11948.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:target"}
tp 5317c4-0-0-4-1 10042.095 141.0 -11954.389 -45.106 2.586
tp 5317c4-0-0-4-2 10044.683 141.0 -11945.513 88.809 79.175
tp 5317c4-0-0-4-3 10058.5 143.0 -11954.5 52.912 26.341
tp 5317c4-0-0-4-4 10050.516 141.0 -11956.511 178.45 79.453
execute as 5317c4-0-0-4-4 at @s run item replace entity @s weapon.mainhand with air
tp 5317c4-0-0-4-5 10055.882 141.0 -11945.49 -90.423 79.496

