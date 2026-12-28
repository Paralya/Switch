
#> switch:maps/survival/stardust_spawn/release_camera
#
# @within	switch:maps/survival/stardust_spawn/intro_spread 195t [ scheduled ]
#

execute if score #rg_stardust_spawn switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-9968,y=-64,z=-9984,dx=15,dy=384,dz=15] run forceload remove -9968 -9984

