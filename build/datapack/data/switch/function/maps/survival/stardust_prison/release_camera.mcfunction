
#> switch:maps/survival/stardust_prison/release_camera
#
# @within	switch:maps/survival/stardust_prison/intro_spread 195t [ scheduled ]
#

execute if score #rg_stardust_prison switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-1920,y=-64,z=-9872,dx=15,dy=384,dz=15] run forceload remove -1920 -9872

