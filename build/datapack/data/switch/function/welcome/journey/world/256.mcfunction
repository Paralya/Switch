
#> switch:welcome/journey/world/256
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/255_258
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10033.95,134.3,-9976.55],Rotation:[-9.6f,-1.97f],OnGround:0b}
tp 5317c4-0-0-2-0 10036.053 132.121 -9974.607 -1.248 -5.028
execute as 5317c4-0-0-2-0 at @s run item replace entity @s weapon.mainhand with bow
execute as 5317c4-0-0-2-0 at @s run summon arrow 10036.05333144651 133.62129688729428 -9974.606739829247 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},Motion:[0.137d,0.324d,2.979d],crit:1b,damage:0.1d,pickup:0b}
execute as 5317c4-0-0-2-0 at @s run playsound minecraft:entity.arrow.shoot ambient @a[distance=..64] ~ ~ ~ 2 1.2
tp 5317c4-0-0-2-1 10030.474 133.166 -9974.493 -75.665 2.721
tp 5317c4-0-0-2-2 10040.207 132.121 -9975.39 41.541 7.584
tp 5317c4-0-0-2-3 10038.992 134.0 -9958.819 90.183 7.802
execute as 5317c4-0-0-2-3 at @s run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-4 10045.312 134.0 -9959.143 87.039 9.338
execute as 5317c4-0-0-2-4 at @s run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-5 10028.522 136.855 -9955.983 -174.115 18.727
tp 5317c4-0-0-2-6 10027.631 131.166 -9959.619 -86.473 9.999
tp 5317c4-0-0-2-7 10050.811 126.0 -9958.768 88.148 9.362
execute as 5317c4-0-0-2-7 at @s run particle block{block_state:"minecraft:light_blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-8 10025.151 122.0 -9958.523 -88.705 8.885
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0

