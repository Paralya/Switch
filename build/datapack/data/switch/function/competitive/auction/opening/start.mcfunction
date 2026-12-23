
#> switch:competitive/auction/opening/start
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/auction/start
#

dialog clear @a[tag=!detached]
title @a[tag=!detached] actionbar ""
scoreboard players set #camera switch.competitive 1
execute in switch:game run function #cinemalya:v1/launch_path {with:{gamemode:"none",duration:123,tags:["switch.auction", "global.ignore.kill", "switch.auction.camera_1"],waypoints:[{args:[-10.5, 104.35, -1999.5, 90.0, 1.1, 4]},{args:[-10.5, 104.35, -1999.5, 90.0, 1.1, 4]},{args:[-10.58, 104.34, -1999.5, 90.0, 1.09, 4]},{args:[-10.91, 104.31, -1999.5, 90.0, 1.02, 4]},{args:[-11.46, 104.25, -1999.5, 90.0, 0.91, 4]},{args:[-12.19, 104.17, -1999.5, 90.0, 0.75, 4]},{args:[-13.07, 104.07, -1999.5, 90.0, 0.55, 4]},{args:[-14.04, 103.97, -1999.5, 90.0, 0.3, 4]},{args:[-15.07, 103.86, -1999.5, 90.0, 0.02, 4]},{args:[-16.13, 103.74, -1999.5, 90.0, -0.3, 4]},{args:[-17.16, 103.63, -1999.5, 90.0, -0.65, 4]},{args:[-18.13, 103.53, -1999.5, 90.0, -1.01, 4]},{args:[-19.01, 103.43, -1999.5, 90.0, -1.37, 4]},{args:[-19.74, 103.35, -1999.5, 90.0, -1.7, 4]},{args:[-20.29, 103.29, -1999.5, 90.0, -1.96, 4]},{args:[-20.62, 103.26, -1999.5, 90.0, -2.13, 4]},{args:[-20.7, 103.25, -1999.5, 90.0, -2.17, 4]},{args:[-20.73, 103.25, -1999.5, 90.0, -2.18, 4]},{args:[-20.79, 103.25, -1999.5, 90.0, -2.19, 4]},{args:[-20.87, 103.25, -1999.5, 90.0, -2.2, 4]},{args:[-20.97, 103.25, -1999.5, 90.0, -2.21, 4]},{args:[-21.09, 103.25, -1999.5, 90.0, -2.23, 4]},{args:[-21.22, 103.25, -1999.5, 90.0, -2.25, 4]},{args:[-21.35, 103.25, -1999.5, 90.0, -2.27, 4]},{args:[-21.48, 103.25, -1999.5, 90.0, -2.29, 4]},{args:[-21.6, 103.25, -1999.5, 90.0, -2.31, 4]},{args:[-21.71, 103.25, -1999.5, 90.0, -2.32, 4]},{args:[-21.8, 103.25, -1999.5, 90.0, -2.34, 4]},{args:[-21.86, 103.25, -1999.5, 90.0, -2.35, 4]},{args:[-21.9, 103.25, -1999.5, 90.0, -2.35, 4]},{args:[-21.9, 103.25, -1999.5, 90.0, -2.35, 4]},{args:[-21.9, 103.25, -1999.5, 90.0, -2.35, 4]}]}}

# The light starts as many steps before the object on sale as it makes
scoreboard players operation #light switch.competitive = #lot switch.competitive
scoreboard players remove #light switch.competitive 12
scoreboard players set #auction_opening_step switch.data 0
scoreboard players set #auction_opening_ticks switch.data 0
scoreboard players set #auction_opening_active switch.data 1

