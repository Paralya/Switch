
#> switch:maps/survival/friends_cube_jump/release_camera
#
# @within	switch:maps/survival/friends_cube_jump/intro_spread 195t [ scheduled ]
#

execute if score #rg_friends_cube_jump switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=4016,y=-64,z=0,dx=15,dy=384,dz=15] run forceload remove 4016 0

