
#> switch:maps/survival/operation_pigclaw/release_camera
#
# @within	switch:maps/survival/operation_pigclaw/intro_spread 195t [ scheduled ]
#

execute if score #rg_operation_pigclaw switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=6240,y=-64,z=6400,dx=15,dy=384,dz=15] run forceload remove 6240 6400

