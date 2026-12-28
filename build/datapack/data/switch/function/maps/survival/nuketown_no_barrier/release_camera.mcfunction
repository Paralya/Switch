
#> switch:maps/survival/nuketown_no_barrier/release_camera
#
# @within	switch:maps/survival/nuketown_no_barrier/intro_spread 195t [ scheduled ]
#

execute if score #rg_nuketown_no_barrier switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=6080,y=-64,z=-9904,dx=15,dy=384,dz=15] run forceload remove 6080 -9904

