
#> switch:maps/survival/bancalvivor_s3/release_camera
#
# @within	switch:maps/survival/bancalvivor_s3/intro_spread 195t [ scheduled ]
#

execute if score #rg_bancalvivor_s3 switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=2144,y=-64,z=6112,dx=15,dy=384,dz=15] run forceload remove 2144 6112

