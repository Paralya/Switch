
#> switch:maps/survival/competitive_palace/release_camera
#
# @within	switch:maps/survival/competitive_palace/intro_spread 195t [ scheduled ]
#

execute if score #rg_competitive_palace switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=0,y=-64,z=-1952,dx=15,dy=384,dz=15] run forceload remove 0 -1952

