
#> switch:maps/survival/friends_pvpbox_end/release_camera
#
# @within	switch:maps/survival/friends_pvpbox_end/intro_spread 195t [ scheduled ]
#

execute if score #rg_friends_pvpbox_end switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=32,y=-64,z=4064,dx=15,dy=384,dz=15] run forceload remove 32 4064

