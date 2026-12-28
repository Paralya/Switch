
#> switch:maps/survival/new_grounds/release_camera
#
# @within	switch:maps/survival/new_grounds/intro_spread 195t [ scheduled ]
#

execute if score #rg_new_grounds switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-5936,y=-64,z=48,dx=15,dy=384,dz=15] run forceload remove -5936 48

