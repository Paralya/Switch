
#> switch:welcome/journey/world/484
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/483_485
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10039.72,144.84,-11950.3],Rotation:[-90.37f,6.38f],OnGround:0b}
tp 5317c4-0-0-4-0 10050.428 141.0 -11949.578 -0.071 78.164
execute as 5317c4-0-0-4-0 at @s run execute on passengers run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.8f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.3f,0.3f,0.3f]}}
tp 5317c4-0-0-4-1 10041.184 141.0 -11954.297 -60.532 3.383
execute as 5317c4-0-0-4-1 at @s run execute on passengers run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.8f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.3f,0.3f,0.3f]}}
tp 5317c4-0-0-4-2 10046.252 141.0 -11945.555 88.552 78.408
execute as 5317c4-0-0-4-2 at @s run data modify entity @s pose set value "crouching"
execute as 5317c4-0-0-4-2 at @s run execute on passengers run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.8f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.3f,0.3f,0.3f]}}
tp 5317c4-0-0-4-3 10058.5 144.0 -11954.5 98.264 22.16
execute as 5317c4-0-0-4-3 at @s run execute on passengers run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.8f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.3f,0.3f,0.3f]}}
tp 5317c4-0-0-4-4 10050.555 142.252 -11955.936 272.923 -14.765
execute as 5317c4-0-0-4-4 at @s run execute on passengers run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.8f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.3f,0.3f,0.3f]}}
tp 5317c4-0-0-4-5 10056.096 141.0 -11945.203 -238.374 4.279
execute as 5317c4-0-0-4-5 at @s run execute on passengers run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.8f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.3f,0.3f,0.3f]}}

