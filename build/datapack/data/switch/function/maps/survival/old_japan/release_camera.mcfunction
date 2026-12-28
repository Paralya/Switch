
#> switch:maps/survival/old_japan/release_camera
#
# @within	switch:maps/survival/old_japan/intro_spread 195t [ scheduled ]
#

execute if score #rg_old_japan switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-5952,y=-64,z=2064,dx=15,dy=384,dz=15] run forceload remove -5952 2064

