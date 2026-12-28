
#> switch:maps/survival/gay_shooter/release_camera
#
# @within	switch:maps/survival/gay_shooter/intro_spread 195t [ scheduled ]
#

execute if score #rg_gay_shooter switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=10048,y=-64,z=-9984,dx=15,dy=384,dz=15] run forceload remove 10048 -9984

