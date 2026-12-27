
#> switch:welcome/journey/world/502
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/502_504
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10044.79,144.19,-11950.45],Rotation:[-96.76f,24.44f],OnGround:1b}
tp 5317c4-0-0-4-0 10048.738 139.968 -11950.811 -50.157 5.823
execute as 5317c4-0-0-4-0 at @s run item replace entity @s weapon.mainhand with water_bucket
tp 5317c4-0-0-4-1 10041.184 141.0 -11954.297 -64.887 3.184
tp 5317c4-0-0-4-2 10047.299 141.0 -11945.583 89.743 77.427
tp 5317c4-0-0-4-3 10058.5 145.42 -11954.5 66.113 22.222
tp 5317c4-0-0-4-4 10050.497 141.0 -11955.861 370.033 1.029
tp 5317c4-0-0-4-5 10057.971 142.001 -11945.335 -239.716 4.855
execute at @s run playsound block.note_block.harp ambient @s ^-143996 ^705454 ^ 100000 1.4142

