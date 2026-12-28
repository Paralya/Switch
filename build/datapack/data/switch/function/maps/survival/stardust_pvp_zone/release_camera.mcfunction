
#> switch:maps/survival/stardust_pvp_zone/release_camera
#
# @within	switch:maps/survival/stardust_pvp_zone/intro_spread 195t [ scheduled ]
#

execute if score #rg_stardust_pvp_zone switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-3888,y=-64,z=-9808,dx=15,dy=384,dz=15] run forceload remove -3888 -9808

