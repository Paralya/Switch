
#> switch:maps/survival/area_51/release_camera
#
# @within	switch:maps/survival/area_51/intro_spread 195t [ scheduled ]
#

execute if score #rg_area_51 switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=32,y=-64,z=2048,dx=15,dy=384,dz=15] run forceload remove 32 2048

