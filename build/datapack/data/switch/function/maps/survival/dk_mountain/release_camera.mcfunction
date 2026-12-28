
#> switch:maps/survival/dk_mountain/release_camera
#
# @within	switch:maps/survival/dk_mountain/intro_spread 195t [ scheduled ]
#

execute if score #rg_dk_mountain switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=6432,y=-64,z=-4864,dx=15,dy=384,dz=15] run forceload remove 6432 -4864

