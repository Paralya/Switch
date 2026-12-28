
#> switch:maps/survival/bombardement/release_camera
#
# @within	switch:maps/survival/bombardement/intro_spread 195t [ scheduled ]
#

execute if score #rg_bombardement switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=10032,y=-64,z=2064,dx=15,dy=384,dz=15] run forceload remove 10032 2064

