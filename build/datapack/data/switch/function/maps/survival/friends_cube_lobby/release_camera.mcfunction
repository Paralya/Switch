
#> switch:maps/survival/friends_cube_lobby/release_camera
#
# @within	switch:maps/survival/friends_cube_lobby/intro_spread 195t [ scheduled ]
#

execute if score #rg_friends_cube_lobby switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-3968,y=-64,z=4064,dx=15,dy=384,dz=15] run forceload remove -3968 4064

