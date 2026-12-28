
#> switch:maps/survival/cigogne/release_camera
#
# @within	switch:maps/survival/cigogne/intro_spread 195t [ scheduled ]
#

execute if score #rg_cigogne switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=8016,y=-64,z=10064,dx=15,dy=384,dz=15] run forceload remove 8016 10064

