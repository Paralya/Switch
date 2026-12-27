
#> switch:welcome/journey/world/656
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/655_657
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6059.8,121.23,10051.81],Rotation:[-2.85f,-4.56f],OnGround:0b}
tp 5317c4-0-0-5-0 6058.635 121.166 10055.271 -163.123 17.382
tp 5317c4-0-0-5-1 6060.302 120.753 10057.646 -234.019 5.8
execute as 5317c4-0-0-5-1 at @s run swing @s mainhand whack 6
tp 5317c4-0-0-5-2 6058.069 121.177 10058.995 187.272 28.122
tp 5317c4-0-0-5-3 6061.066 121.166 10058.356 126.158 6.16
tp 5317c4-0-0-5-4 6057.896 120.0 10050.481 -2.112 -4.256
tp 5317c4-0-0-5-5 6061.857 120.0 10050.443 2.106 1.0
execute at @s run playsound block.note_block.bass ambient @s ^0 ^960000 ^ 100000 0.8909
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

