
#> switch:maps/survival/friends_pvpbox_ice/release_camera
#
# @within	switch:maps/survival/friends_pvpbox_ice/intro_spread 195t [ scheduled ]
#

execute if score #rg_friends_pvpbox_ice switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=4000,y=-64,z=4032,dx=15,dy=384,dz=15] run forceload remove 4000 4032

