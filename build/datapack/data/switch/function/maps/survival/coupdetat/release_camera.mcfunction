
#> switch:maps/survival/coupdetat/release_camera
#
# @within	switch:maps/survival/coupdetat/intro_spread 195t [ scheduled ]
#

execute if score #rg_coupdetat switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-4000,y=-64,z=2000,dx=15,dy=384,dz=15] run forceload remove -4000 2000

