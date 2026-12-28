
#> switch:maps/survival/snow_travel/release_camera
#
# @within	switch:maps/survival/snow_travel/intro_spread 195t [ scheduled ]
#

execute if score #rg_snow_travel switch.data matches 0.. run return 0
execute in switch:game unless entity @e[type=marker,tag=switch.checkpoint,x=-5888,y=-64,z=-3888,dx=15,dy=384,dz=15] run forceload remove -5888 -3888

